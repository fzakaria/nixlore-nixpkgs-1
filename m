From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.6.4 -> 0.6.5
Date: Sun, 04 Feb 2024 06:09:05 +0000
Message-ID: <286218.rc1477185024@nixpkgs.nixlore.dev>
In-Reply-To: <286218.patch.3c5e44162a1f@nixpkgs.nixlore.dev>
References: <286218@nixpkgs.nixlore.dev> <286218.patch.3c5e44162a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286218#discussion_r1477185024
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
> @@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
>      RUSTFLAGS = "-Z relro-level=partial";
>    };
>  
> -  cargoSha256 = "sha256-4bzLZt45ZLTZyZPZ4Nkvz7mNe4oqOIoaZUbCbNWBKG0=";
> +  cargoSha256 = "sha256-CHagzXTG9AfrFd3WmHanQ+YddMgmVxSuB8vK98A1Mlw=";

```suggestion
  cargoHash = "sha256-CHagzXTG9AfrFd3WmHanQ+YddMgmVxSuB8vK98A1Mlw=";
```
