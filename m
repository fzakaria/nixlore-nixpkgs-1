From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] assimp: 5.4.3 -> 6.0.2, modernize
Date: Fri, 04 Jul 2025 10:08:01 +0000
Message-ID: <422357.c3035338437@nixpkgs.nixlore.dev>
In-Reply-To: <422357@nixpkgs.nixlore.dev>
References: <422357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422357#issuecomment-3035338437
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422357 --package assimp`
Commit: `af950e82caf8e25e9854ed221ab3e2d0b670384d`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- assimp
- assimp.dev (assimp.dev.dev, assimp.dev.lib)
- assimp.lib (assimp.lib.dev, assimp.lib.lib)

---

Error logs: `aarch64-linux`

assimp
<pre>[       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndVersion (0 ms)
[ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndHashInStem
[       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndHashInStem (0 ms)
[ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndInvalidVersion
[       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndInvalidVersion (0 ms)
[ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndDotAndHashInStem
[       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndDotAndHashInStem (0 ms)
[ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithTwoExtensions
[       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithTwoExtensions (0 ms)
[----------] 8 tests from ExtensionTests/ExtensionTest (0 ms total)

[----------] Global test environment tear-down
[==========] 591 tests from 117 test suites ran. (4470 ms total)
[  PASSED  ] 588 tests.
[  FAILED  ] 3 tests, listed below:
[  FAILED  ] AssimpAPITest_aiMatrix3x3.aiMatrix3FromToTest
[  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4FromToTest
[  FAILED  ] AssimpAPITest_aiQuaternion.aiQuaternionFromNormalizedQuaternionTest

 3 FAILED TESTS</pre>
