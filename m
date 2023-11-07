From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init haystack
Date: Tue, 07 Nov 2023 15:19:52 +0000
Message-ID: <265845.rc1385092710@nixpkgs.nixlore.dev>
In-Reply-To: <265845.patch.4d0b27d8554d@nixpkgs.nixlore.dev>
References: <265845@nixpkgs.nixlore.dev> <265845.patch.4d0b27d8554d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265845#discussion_r1385092710
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4927,6 +4927,8 @@ self: super: with self; {
>  
>    hawkauthlib = callPackage ../development/python-modules/hawkauthlib { };
>  
> +  haystack = callPackage ../development/python-modules/haystack { };

```suggestion
  farm-haystack = callPackage ../development/python-modules/farm-haystack { };
```
