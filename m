From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.can-isotp: init at 2.0.6
Date: Fri, 13 Sep 2024 05:30:28 +0000
Message-ID: <341270.rc1758203334@nixpkgs.nixlore.dev>
In-Reply-To: <341270.patch.dac076fdd787@nixpkgs.nixlore.dev>
References: <341270@nixpkgs.nixlore.dev> <341270.patch.dac076fdd787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341270#discussion_r1758203334
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10211,6 +10211,8 @@ self: super: with self; {
>  
>    python-can = callPackage ../development/python-modules/python-can { };
>  
> +  python-can-isotp = callPackage ../development/python-modules/python-can-isotp { };

```suggestion
  can-isotp = callPackage ../development/python-modules/can-isotp { };
```
