From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vunit: init at 4.7.0
Date: Thu, 22 Aug 2024 13:59:58 +0000
Message-ID: <336227.rc1727119200@nixpkgs.nixlore.dev>
In-Reply-To: <336227.rc1724300540@nixpkgs.nixlore.dev>
References: <336227@nixpkgs.nixlore.dev> <336227.rc1724300540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336227#discussion_r1727119200
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17353,6 +17353,8 @@ self: super: with self; {
>  
>    vulture = callPackage ../development/python-modules/vulture { };
>  
> +  vunit = callPackage ../development/python-modules/vunit { };

```suggestion
  vunit-hdl = callPackage ../development/python-modules/vunit-hdl { };
```
See above.
