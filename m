From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hebi-py: init at 2.7.9
Date: Fri, 06 Dec 2024 06:01:21 +0000
Message-ID: <351799.rc1872649350@nixpkgs.nixlore.dev>
In-Reply-To: <351799.patch.40e8e7a4671f@nixpkgs.nixlore.dev>
References: <351799@nixpkgs.nixlore.dev> <351799.patch.40e8e7a4671f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351799#discussion_r1872649350
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5754,6 +5754,8 @@ self: super: with self; {
>  
>    heatzypy = callPackage ../development/python-modules/heatzypy { };
>  
> +  hebi = callPackage ../development/python-modules/hebi { };

```suggestion
  hebi-py = callPackage ../development/python-modules/hebi-py { };
```
