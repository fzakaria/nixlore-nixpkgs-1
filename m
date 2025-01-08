From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-tasks: 0.6.1 -> 0.8.0
Date: Wed, 08 Jan 2025 03:25:55 +0000
Message-ID: <371811.rc1906333934@nixpkgs.nixlore.dev>
In-Reply-To: <371811.patch.e12eb3ea24df@nixpkgs.nixlore.dev>
References: <371811@nixpkgs.nixlore.dev> <371811.patch.e12eb3ea24df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371811#discussion_r1906333934
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vault-tasks/package.nix b/pkgs/by-name/va/vault-tasks/package.nix
> @@ -5,14 +5,14 @@
>  }:
>  rustPlatform.buildRustPackage rec {
>    pname = "vault-tasks";
> -  version = "0.6.1";
> +  version = "0.8.0";

Since you tag your releases, you can make this auto-update with 
 ```
  passthru.updateScript = nix-update-script { };
```
