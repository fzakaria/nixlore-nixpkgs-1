From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 27 Jan 2025 13:12:51 +0000
Message-ID: <308720.rc1930507562@nixpkgs.nixlore.dev>
In-Reply-To: <308720.patch.0fb375753829@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.patch.0fb375753829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1930507562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixivfe/package.nix b/pkgs/by-name/pi/pixivfe/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  makeBinaryWrapper,
> +}:
> +
> +# NOTE: Please do not forget to manually update these fields!
> +let
> +  revision = "19b09e7";
> +  date = "2025.01.10";
> +in

```suggestion
```
lets avoid this manual, unnecessary task
