From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib25519: use finalAttrs & add NGI team
Date: Mon, 07 Jul 2025 09:04:50 +0000
Message-ID: <423143.rc2189436329@nixpkgs.nixlore.dev>
In-Reply-To: <423143.patch.4f268199dc00@nixpkgs.nixlore.dev>
References: <423143@nixpkgs.nixlore.dev> <423143.patch.4f268199dc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423143#discussion_r2189436329
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
> @@ -66,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
>      tests.version = testers.testVersion {
>        package = lib25519;

`finalAttrs.finalPackage`?
