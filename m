From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 14:30:01 +0000
Message-ID: <300481.rc1545701289@nixpkgs.nixlore.dev>
In-Reply-To: <300481.patch.8d83d69b74f1@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.patch.8d83d69b74f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545701289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5842,6 +5844,7 @@ self: super: with self; {
>  
>    iso-639 = callPackage ../development/python-modules/iso-639 { };
>  
> +

```suggestion
```
