From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _0xproto: init at 1.300
Date: Wed, 25 Oct 2023 17:23:28 +0000
Message-ID: <263351.rc1372093748@nixpkgs.nixlore.dev>
In-Reply-To: <263351.patch.effe62a77a83@nixpkgs.nixlore.dev>
References: <263351@nixpkgs.nixlore.dev> <263351.patch.effe62a77a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263351#discussion_r1372093748
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29757,6 +29757,8 @@ with pkgs;
>  
>    office-code-pro = callPackage ../data/fonts/office-code-pro { };
>  
> +  _0xproto = callPackage ../data/fonts/ohxproto { };

eval seems to complain about this

```suggestion
  _0xproto = callPackage ../data/fonts/0xproto { };
```
