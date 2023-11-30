From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moreutils: 0.67 -> 0.68
Date: Thu, 30 Nov 2023 08:38:20 +0000
Message-ID: <271148.rc1410328994@nixpkgs.nixlore.dev>
In-Reply-To: <271148.patch.44638da128c5@nixpkgs.nixlore.dev>
References: <271148@nixpkgs.nixlore.dev> <271148.patch.44638da128c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271148#discussion_r1410328994
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/moreutils/default.nix b/pkgs/tools/misc/moreutils/default.nix
> @@ -9,16 +9,17 @@
> [...]
> -  version = "0.67";
> +  version = "0.68";
>  
>    src = fetchgit {
>      url = "git://git.joeyh.name/moreutils";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-8Mu7L3KqOsW9OmidMkWB+q9TofHd1P1sbsNrtE4MUoA=";
> +    sha256 = "sha256-kOY12oejH0xKaaPrKem+l0PACqyPqD4P1jEjOYfNntM=";

```suggestion
    hash = "sha256-kOY12oejH0xKaaPrKem+l0PACqyPqD4P1jEjOYfNntM=";
```
