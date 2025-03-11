From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manga-tui: 0.5.0 -> 0.6.0
Date: Tue, 11 Mar 2025 23:03:37 +0000
Message-ID: <388947.rc1990246687@nixpkgs.nixlore.dev>
In-Reply-To: <388947.patch.7220a874fb29@nixpkgs.nixlore.dev>
References: <388947@nixpkgs.nixlore.dev> <388947.patch.7220a874fb29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388947#discussion_r1990246687
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
> @@ -21,27 +20,25 @@ rustPlatform.buildRustPackage {
> [...]
> -      with darwin.apple_sdk.frameworks;
> -      [
> -        Security
> -        SystemConfiguration
> -      ]
> -    );
> +  buildInputs = [
> +    dbus

```suggestion
    (lib.getDev openssl)
```
