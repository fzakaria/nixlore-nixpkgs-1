From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Fri, 09 Aug 2024 12:07:03 +0000
Message-ID: <286496.rc1711345792@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1711345792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9056,6 +9056,8 @@ self: super: with self; {
>  
>    nextdns = callPackage ../development/python-modules/nextdns { };
>  
> +  nf-core = callPackage ../developement/python-modules/nf-core { };

Typo causing evaluation failure:

```suggestion
  nf-core = callPackage ../development/python-modules/nf-core { };
```

Tip: always copy paste such repetitive lines...
