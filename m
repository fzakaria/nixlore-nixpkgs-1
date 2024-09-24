From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 06:26:31 +0000
Message-ID: <341643.rc1772704118@nixpkgs.nixlore.dev>
In-Reply-To: <341643.rc1772484842@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.rc1772484842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1772704118
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "alive2";
> +    rev = "05a964284056b38a6dc1f807e7acad64a0308328";
> +    sha256 = "sha256-9Wwt5p6Zg+A8CRs5DSMqxMmapNRBzdL5IzaqXp0drDA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    git

yes, otherwise it errors out with : 

```
       > CMake Error at /nix/store/ih3wsahlr3d787jc4kzqizp6syq6hy29-cmake-3.29.3/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
       >   Could NOT find Git (missing: GIT_EXECUTABLE)
       > Call Stack (most recent call first):
       >   /nix/store/ih3wsahlr3d787jc4kzqizp6syq6hy29-cmake-3.29.3/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/ih3wsahlr3d787jc4kzqizp6syq6hy29-cmake-3.29.3/share/cmake-3.29/Modules/FindGit.cmake:128 (find_package_handle_standard_args)
       >   CMakeLists.txt:50 (find_package)
```
