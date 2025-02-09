From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl_gamecontrollerdb: init at 0-unstable-2025-06-14
Date: Sun, 09 Feb 2025 20:40:51 +0000
Message-ID: <348358.rc1948235117@nixpkgs.nixlore.dev>
In-Reply-To: <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
References: <348358@nixpkgs.nixlore.dev> <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348358#discussion_r1948235117
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "sdl_gamecontrollerdb";
> +  version = "0-unstable-2024-11-05";
> +
> +  src = fetchFromGitHub {
> +    owner = "mdqinc";
> +    repo = "SDL_GameControllerDB";
> +    rev = "cfc2bffe0ad29fea2bec7a0f4cb19dead5703ea8";
> +    hash = "sha256-BEN0/q+7iLVmPpOO3i80nuLYpr7KiHd2ONxKmDIJuWU=";

```suggestion
    rev = "26f70da7756497b819282d4a4b16cf4779b5ffcf";
    hash = "sha256-lJAfaetlz/ClFQUw/i5QYpZDYtDzP5QQ1u943xrophQ=";
```
