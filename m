From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.6.1 -> 1.7
Date: Wed, 02 Jul 2025 18:49:49 +0000
Message-ID: <421878.rc2180766182@nixpkgs.nixlore.dev>
In-Reply-To: <421878.patch.ed6b1eea15b2@nixpkgs.nixlore.dev>
References: <421878@nixpkgs.nixlore.dev> <421878.patch.ed6b1eea15b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421878#discussion_r2180766182
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -36,11 +39,11 @@ rustPlatform.buildRustPackage {
>      owner = "cachix";
>      repo = "devenv";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
