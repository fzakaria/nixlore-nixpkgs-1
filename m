From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Tue, 24 Jun 2025 07:11:51 +0000
Message-ID: <388787.c2999101626@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#issuecomment-2999101626
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 388787`
Commit: `e3914b58350d646ea6d51dd2189d9612776d6419`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- unity-test
- unity-test.dev

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- unity-test
- unity-test.dev

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- unity-test
- unity-test.dev

---
### `aarch64-darwin`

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

Error logs: `x86_64-darwin`

unity-test
<pre>Should Runner_testRunnerGenerator_DefaultsThroughOptions
sh: gcc: command not found
rake aborted!
Command failed. (Returned 127)
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile_helper.rb:178:in `execute'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile_helper.rb:141:in `compile'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1257:in `runner_test'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1331:in `block (2 levels) in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile_helper.rb:87:in `should'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1312:in `block in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1309:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/tests/test_generate_test_runner.rb:1309:in `<top (required)>'
<internal:/nix/store/sddfr02mywww33rs8h8d37ijc0cjc1sx-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
<internal:/nix/store/sddfr02mywww33rs8h8d37ijc0cjc1sx-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile:57:in `block (3 levels) in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile:56:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-1/source/test/rakefile:56:in `block (2 levels) in <top (required)>'
/nix/store/iimqqfjn0irv17dkg43vzram8dsz8fii-ruby3.3-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
Tasks: TOP => ci => test:ci => test:scripts
(See full trace by running task with --trace)</pre>

---

Error logs: `aarch64-darwin`

unity-test
<pre>Should Runner_testRunnerGenerator_DefaultsThroughOptions
sh: gcc: command not found
rake aborted!
Command failed. (Returned 127)
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:178:in `execute'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:141:in `compile'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/tests/test_generate_test_runner.rb:1257:in `runner_test'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/tests/test_generate_test_runner.rb:1331:in `block (2 levels) in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile_helper.rb:87:in `should'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/tests/test_generate_test_runner.rb:1312:in `block in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/tests/test_generate_test_runner.rb:1309:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/tests/test_generate_test_runner.rb:1309:in `<top (required)>'
<internal:/nix/store/a8snvvh4jfad51maisjlrnxmix2f30ab-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
<internal:/nix/store/a8snvvh4jfad51maisjlrnxmix2f30ab-ruby-3.3.8/lib/ruby/3.3.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile:57:in `block (3 levels) in <top (required)>'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile:56:in `each'
/private/tmp/nix-build-unity-test-2.6.1.drv-0/source/test/rakefile:56:in `block (2 levels) in <top (required)>'
/nix/store/409wxbzk6a5y551amr1f6nik3l0ls93y-ruby3.3-rake-13.2.1/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
Tasks: TOP => ci => test:ci => test:scripts
(See full trace by running task with --trace)</pre>
