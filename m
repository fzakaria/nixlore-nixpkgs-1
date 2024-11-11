From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ropper: 1.3.8 -> 1.3.10
Date: Mon, 11 Nov 2024 07:17:41 +0000
Message-ID: <355042.rc1836057276@nixpkgs.nixlore.dev>
In-Reply-To: <355042.patch.a3f5de3a736f@nixpkgs.nixlore.dev>
References: <355042@nixpkgs.nixlore.dev> <355042.patch.a3f5de3a736f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355042#discussion_r1836057276
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ropper/default.nix b/pkgs/development/python-modules/ropper/default.nix
> @@ -10,16 +10,16 @@
> [...]
>      owner = "sashs";
>      repo = "Ropper";
>      rev = "v${version}";
> -    hash = "sha256-agbqP5O9QEP5UKkaWI5HxAlMsCBPKNSLnAAo2WFDXS8=";
> +    hash = "sha256-yuHJ+EpglumEAXEu0iJKIXK1ouW1yptNahM9Wmk7AW4=";
>    };
>  
>    propagatedBuildInputs = [

```suggestion
  build-system = [
    setuptools
  ];

  dependencies = [
```
