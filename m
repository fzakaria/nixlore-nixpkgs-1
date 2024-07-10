From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.craft-providers: 1.24.0 -> 1.24.1
Date: Wed, 10 Jul 2024 11:46:29 +0000
Message-ID: <325601.rc1672124394@nixpkgs.nixlore.dev>
In-Reply-To: <325601.patch.6b4f23015cff@nixpkgs.nixlore.dev>
References: <325601@nixpkgs.nixlore.dev> <325601.patch.6b4f23015cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325601#discussion_r1672124394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6483,6 +6483,8 @@ self: super: with self; {
>  
>    keyring = callPackage ../development/python-modules/keyring { };
>  
> +  keyring-24 = callPackage ../development/python-modules/keyring-24 { };

```suggestion
  keyring_24 = callPackage ../development/python-modules/keyring_24 { };
```
