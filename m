From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Flake) Build failure: edencommon (and therefore watchman) on arm64-darwin intermittently fails to build on master
Date: Tue, 31 Mar 2026 15:06:25 +0000
Message-ID: <368745.c4163352411@nixpkgs.nixlore.dev>
In-Reply-To: <368745@nixpkgs.nixlore.dev>
References: <368745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368745#issuecomment-4163352411
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still seems flaky... I just had a local rebuild which failed, but trying again immediately succeeded.  [edencommon.log](https://github.com/user-attachments/files/26382048/edencommon.log)

```
CMake Error at /nix/store/xmyh14d786955sjzgv48ry485sd1fyn6-cmake-4.1.2/share/cmake-4.1/Modules/GoogleTestAddTests.cmake:132 (message):
  Error running test executable.

    Path: '/nix/var/nix/b/767zaabpn0nz94kzkn4fcaa9fx/source/build/eden/common/os/test/os_test'
    Working directory: '/nix/var/nix/b/767zaabpn0nz94kzkn4fcaa9fx/source/build/eden/common/os/test'
    Result: Process terminated due to timeout
    Output:


Call Stack (most recent call first):
  /nix/store/xmyh14d786955sjzgv48ry485sd1fyn6-cmake-4.1.2/share/cmake-4.1/Modules/GoogleTestAddTests.cmake:275 (gtest_discover_tests_impl)
```
