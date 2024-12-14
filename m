From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkradiant: init at 3.9.0
Date: Sat, 14 Dec 2024 19:48:57 +0000
Message-ID: <358833.c2543325518@nixpkgs.nixlore.dev>
In-Reply-To: <358833@nixpkgs.nixlore.dev>
References: <358833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358833#issuecomment-2543325518
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails on Darwin, please mark as broken or fix.
> 
> ```
> -- Checking for module 'gl'
> --   No package 'gl' found
> CMake Error at /nix/store/6paqqjczjfv8z2i6qr7gdfq21n0rbglr-cmake-3.30.5/share/cmake-3.30/Modules/FindPkgConfig.cmake:645 (message):
>   The following required packages were not found:
>    - gl
> Call Stack (most recent call first):
>   /nix/store/6paqqjczjfv8z2i6qr7gdfq21n0rbglr-cmake-3.30.5/share/cmake-3.30/Modules/FindPkgConfig.cmake:873 (_pkg_check_modules_internal)
>   CMakeLists.txt:56 (pkg_check_modules)
> -- Configuring incomplete, errors occurred!
> ```

For the time being, I will indicate that the package is broken for darwin, I am not able to test on mac.
