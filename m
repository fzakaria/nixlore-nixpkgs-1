From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: fix and enable strictDeps
Date: Fri, 17 Jan 2025 20:27:18 +0000
Message-ID: <361689.c2599137201@nixpkgs.nixlore.dev>
In-Reply-To: <361689@nixpkgs.nixlore.dev>
References: <361689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361689#issuecomment-2599137201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
fcitx5-chinese-addons> -- Detecting CXX compile features - done
fcitx5-chinese-addons> CMake Error at CMakeLists.txt:4 (find_package):
fcitx5-chinese-addons>   By not providing "FindECM.cmake" in CMAKE_MODULE_PATH this project has
fcitx5-chinese-addons>   asked CMake to find a package configuration file provided by "ECM", but
fcitx5-chinese-addons>   CMake did not find one.
fcitx5-chinese-addons>
fcitx5-chinese-addons>   Could not find a package configuration file provided by "ECM" with any of
fcitx5-chinese-addons>   the following names:
fcitx5-chinese-addons>
fcitx5-chinese-addons>     ECMConfig.cmake
fcitx5-chinese-addons>     ecm-config.cmake
fcitx5-chinese-addons>
fcitx5-chinese-addons>   Add the installation prefix of "ECM" to CMAKE_PREFIX_PATH or set "ECM_DIR"
fcitx5-chinese-addons>   to a directory containing one of the above files.  If "ECM" provides a
fcitx5-chinese-addons>   separate development package or SDK, be sure it has been installed.
fcitx5-chinese-addons>
fcitx5-chinese-addons>
fcitx5-chinese-addons> -- Configuring incomplete, errors occurred!
```
