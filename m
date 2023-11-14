From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.trackpy: disable failing tests
Date: Tue, 14 Nov 2023 09:15:31 +0000
Message-ID: <267396.rc1392245607@nixpkgs.nixlore.dev>
In-Reply-To: <267396.patch.3c2e6137efe1@nixpkgs.nixlore.dev>
References: <267396@nixpkgs.nixlore.dev> <267396.patch.3c2e6137efe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267396#discussion_r1392245607
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
> @@ -52,6 +57,14 @@ buildPythonPackage rec {
>      "trackpy"
>    ];
>  
> +  disabledTests = [
> +    # AttributeError, IndexError

I'm not familiar with this package, but according to the error logs, I guess this package is not compatible with pandas 2.0 at all.
