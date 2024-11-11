From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Mon, 11 Nov 2024 10:57:25 +0000
Message-ID: <353386.rc1836490009@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1836490009
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +}:
> +let
> +  py-pkgs = python3.pkgs;
> +in

```suggestion
```

That's `python3Packages`.
