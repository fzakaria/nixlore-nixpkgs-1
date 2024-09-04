From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Wed, 04 Sep 2024 12:16:23 +0000
Message-ID: <338373.rc1743671103@nixpkgs.nixlore.dev>
In-Reply-To: <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.patch.739b5e739615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1743671103
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  fetchPypi,
> +  python3,
> +}:
> +let
> +  pname = "passhole";
> +  version = "1.10.0";

Move into the package.
```suggestion

```
