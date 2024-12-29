From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Sun, 29 Dec 2024 22:18:12 +0000
Message-ID: <317377.rc1899200728@nixpkgs.nixlore.dev>
In-Reply-To: <317377.patch.fa7de8c12bb8@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.patch.fa7de8c12bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1899200728
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9985,6 +9985,8 @@ self: super: with self; {
>  
>    patch-ng = callPackage ../development/python-modules/patch-ng { };
>  
> +  patchpy =  callPackage ../development/python-modules/patchpy { };

```suggestion
  patchpy = callPackage ../development/python-modules/patchpy { };
```

Nit: typo
