From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Mon, 16 Oct 2023 04:19:16 +0000
Message-ID: <261266.rc1360087221@nixpkgs.nixlore.dev>
In-Reply-To: <261266@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1360087221
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8263,6 +8263,9 @@ self: super: with self; {
>      tesseract = pkgs.tesseract5;
>    };
>  
> +  octodns-hetzner = callPackage ../development/python-modules/octodns-hetzner { };
> +  octodns-powerdns = callPackage ../development/python-modules/octodns-powerdns { };

```suggestion
  octodns-hetzner = callPackage ../development/python-modules/octodns-hetzner { };

  octodns-powerdns = callPackage ../development/python-modules/octodns-powerdns { };
```
