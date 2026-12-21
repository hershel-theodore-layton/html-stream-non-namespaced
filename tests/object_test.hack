/** html-stream-non-namespaced is MIT licensed, see /LICENSE. */
namespace HTL\HTMLStreamNonNamespaced\Tests;

use namespace HTL\TestChain;
use type embed;
use function HTL\Expect\expect;

<<TestChain\Discover>>
function object_test(TestChain\Chain $chain)[]: TestChain\Chain {
  return $chain->group(__FUNCTION__)
    ->testAsync('spread_embed_into_object', async ()[defaults] ==> {
      $embed = <embed src="movie.mp4" width={640} />;
      $object = <:object {...$embed}>Fallback</:object>;
      expect(await $object->toHTMLStringAsync())
        ->toEqual('<object width="640">Fallback</object>');
    })
    ->testAsync('spread_object_into_embed', async ()[defaults] ==> {
      $object = <:object data="movie.mp4" width={640} />;
      $embed = <embed {...$object} />;
      expect(await $embed->toHTMLStringAsync())->toEqual('<embed width="640">');
    });
}
