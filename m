From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: fix and enable strictDeps
Date: Fri, 06 Dec 2024 17:08:30 +0000
Message-ID: <361689.c2523761302@nixpkgs.nixlore.dev>
In-Reply-To: <361689@nixpkgs.nixlore.dev>
References: <361689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361689#issuecomment-2523761302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build now:

```
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:5 (find_package):
  By not providing "FindECM.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "ECM", but
  CMake did not find one.
  Could not find a package configuration file provided by "ECM" with any of
  the following names:
    ECMConfig.cmake
    ecm-config.cmake
  Add the installation prefix of "ECM" to CMAKE_PREFIX_PATH or set "ECM_DIR"
  to a directory containing one of the above files.  If "ECM" provides a
  separate development package or SDK, be sure it has been installed.
-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/03c64q86h88kqhwsgsc7zrrww66phh19-fcitx5-5.1.11.drv' failed with exit code 1;
```
