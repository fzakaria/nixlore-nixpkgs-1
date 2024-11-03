From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ultralytics_thop: init at 2.0.8
Date: Sun, 03 Nov 2024 13:07:30 +0000
Message-ID: <344322.rc1826978828@nixpkgs.nixlore.dev>
In-Reply-To: <344322.patch.d09800c3acde@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev> <344322.patch.d09800c3acde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322#discussion_r1826978828
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16843,6 +16843,8 @@ self: super: with self; {
>  
>    ultraheat-api = callPackage ../development/python-modules/ultraheat-api { };
>  
> +  ultralytics_thop = callPackage ../development/python-modules/ultralytics_thop { };

```suggestion
  ultralytics-thop = callPackage ../development/python-modules/ultralytics-thop { };
```
