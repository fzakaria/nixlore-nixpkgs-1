From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.analytics-python: init at 1.4.0
Date: Fri, 17 Nov 2023 01:49:23 +0000
Message-ID: <267949.rc1396579163@nixpkgs.nixlore.dev>
In-Reply-To: <267949.patch.326162798804@nixpkgs.nixlore.dev>
References: <267949@nixpkgs.nixlore.dev> <267949.patch.326162798804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267949#discussion_r1396579163
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -512,6 +512,8 @@ self: super: with self; {
>  
>    amqtt = callPackage ../development/python-modules/amqtt { };
>  
> +  analytics-python = callPackage ../development/python-modules/analytics-python { };

```suggestion
  segment-analytics-python = callPackage ../development/python-modules/segment-analytics-python { };
```
ditto
