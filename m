From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Tue, 24 Jun 2025 21:22:48 +0000
Message-ID: <388787.c3001907990@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#issuecomment-3001907990
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 388787`

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/15861653136

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- unity-test
- unity-test.dev

---
### `aarch64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- unity-test
- unity-test.dev

---

Error logs: `aarch64-linux`

unity-test
<pre>Should Runner_testRunnerGenerator_DefaultsThroughOptions
gcc: error: unrecognized command-line option '-m64'
rake aborted!
Command failed. (Returned 1)
/build/source/test/rakefile_helper.rb:178:in `execute'
/build/source/test/rakefile_helper.rb:141:in `compile'
/build/source/test/tests/test_generate_test_runner.rb:1257:in `runner_test'
/build/source/test/tests/test_generate_test_runner.rb:1331:in `block (2 levels) in <top (required)>'
/build/source/test/rakefile_helper.rb:87:in `should'
/build/source/test/tests/test_generate_test_runner.rb:1312:in `block in <top (required)>'
/build/source/test/tests/test_generate_test_runner.rb:1309:in `each'
/build/source/test/tests/test_generate_test_runner.rb:1309:in `<top (required)>'
<internal:/nix/store/fcs4vlvzd2cjxvznpz5hqjd5c6f1x9ky-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
<internal:/nix/store/fcs4vlvzd2cjxvznpz5hqjd5c6f1x9ky-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
/build/source/test/rakefile:57:in `block (3 levels) in <top (required)>'
/build/source/test/rakefile:56:in `each'
/build/source/test/rakefile:56:in `block (2 levels) in <top (required)>'
/nix/store/h6svlpvdhk4jz4z2ygmx2d4a15pqiwh0-ruby3.3-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
Tasks: TOP => ci => test:ci => test:scripts
(See full trace by running task with --trace)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- unity-test
- unity-test.dev

---

Error logs: `x86_64-darwin`

unity-test
<pre>20 errors generated.
In file included from ../tests/test_unity_arrays.c:10:
../tests/self_assessment_utils.h:89:5: error: unsafe buffer access [-Werror,-Wunsafe-buffer-usage]
   89 |     putcharSpyBuffer[indexSpyBuffer] = '\0';
      |     ^~~~~~~~~~~~~~~~
../tests/self_assessment_utils.h:102:13: error: unsafe buffer access [-Werror,-Wunsafe-buffer-usage]
  102 |             putcharSpyBuffer[indexSpyBuffer++] = (char)c;
      |             ^~~~~~~~~~~~~~~~
2 errors generated.
make: *** [Makefile:50: coverage] Error 1
rake aborted!
Command failed. (Returned 2)
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:178:in `execute'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:313:in `block in run_make_tests'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:311:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:311:in `run_make_tests'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile:63:in `block (2 levels) in <top (required)>'
/nix/store/iimqqfjn0irv17dkg43vzram8dsz8fii-ruby3.3-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
Tasks: TOP => ci => test:ci => test:make
(See full trace by running task with --trace)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- unity-test
- unity-test.dev

---

Error logs: `aarch64-darwin`

unity-test
<pre>20 errors generated.
In file included from ../tests/test_unity_arrays.c:10:
../tests/self_assessment_utils.h:89:5: error: unsafe buffer access [-Werror,-Wunsafe-buffer-usage]
   89 |     putcharSpyBuffer[indexSpyBuffer] = '\0';
      |     ^~~~~~~~~~~~~~~~
../tests/self_assessment_utils.h:102:13: error: unsafe buffer access [-Werror,-Wunsafe-buffer-usage]
  102 |             putcharSpyBuffer[indexSpyBuffer++] = (char)c;
      |             ^~~~~~~~~~~~~~~~
2 errors generated.
make: *** [Makefile:50: coverage] Error 1
rake aborted!
Command failed. (Returned 2)
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:178:in `execute'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:313:in `block in run_make_tests'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:311:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:311:in `run_make_tests'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile:63:in `block (2 levels) in <top (required)>'
/nix/store/409wxbzk6a5y551amr1f6nik3l0ls93y-ruby3.3-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
Tasks: TOP => ci => test:ci => test:make
(See full trace by running task with --trace)</pre>
