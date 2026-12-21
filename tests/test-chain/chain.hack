/** html-stream-non-namespaced is MIT licensed, see /LICENSE. */
namespace HTL\Project_452cb5b79152\GeneratedTestChain;

use namespace HTL\TestChain;
use type HTL\Pragma\Pragmas;

<<file: Pragmas(vec['PhaLinters', 'digest:722c96dbc5e1e3fa68a5'])>>

async function tests_async(
  TestChain\ChainController<\HTL\TestChain\Chain> $controller,
)[defaults]: Awaitable<TestChain\ChainController<\HTL\TestChain\Chain>> {
  return $controller
    ->addTestGroup(\HTL\HTMLStreamNonNamespaced\Tests\object_test<>);
}
