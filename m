From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: 5.5.5 -> 5.6.6, python311Packages.xrootd: init at 5.6.6
Date: Mon, 12 Feb 2024 22:42:51 +0000
Message-ID: <285505.c1939731544@nixpkgs.nixlore.dev>
In-Reply-To: <285505@nixpkgs.nixlore.dev>
References: <285505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285505#issuecomment-1939731544
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`root` builds fine on darwin on `master`...
Here fails with
```
-- Looking for XROOTD
CMake Error at /nix/store/2p9vvs21zafdidglhrmqn84pjxz9y63v-xrootd-5.6.6-dev/lib/cmake/XRootD/XRootDConfig.cmake:32 (message):
  File or directory referenced by variable XRootD_DATA_DIR does not exist !
Call Stack (most recent call first):
  /nix/store/2p9vvs21zafdidglhrmqn84pjxz9y63v-xrootd-5.6.6-dev/lib/cmake/XRootD/XRootDConfig.cmake:76 (set_and_check)
  cmake/modules/SearchInstalledSoftware.cmake:18 (_find_package)
  cmake/modules/SearchInstalledSoftware.cmake:991 (find_package)
  CMakeLists.txt:300 (include)
```
