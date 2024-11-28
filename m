From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.njs: 0.8.4 -> 0.8.7
Date: Thu, 28 Nov 2024 19:20:42 +0000
Message-ID: <358923.rc1862619526@nixpkgs.nixlore.dev>
In-Reply-To: <358923.patch.23ea20a03fa2@nixpkgs.nixlore.dev>
References: <358923@nixpkgs.nixlore.dev> <358923.patch.23ea20a03fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358923#discussion_r1862619526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -505,11 +505,12 @@ let self = {
> [...]
>      name = "njs";
> -    src = fetchhg {
> -      url = "https://hg.nginx.org/njs";
> -      rev = "0.8.4";
> -      sha256 = "sha256-SooPFx4WNEezPD+W/wmMLY+FdkGRoojLNUFbhn3Riyg=";
> -      name = "nginx-njs";
> +    src = fetchFromGitHub {
> +      name = "njs";

```suggestion
```
