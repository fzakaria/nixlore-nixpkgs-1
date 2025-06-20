From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librashader: fix building with stable rust
Date: Fri, 20 Jun 2025 11:18:49 +0000
Message-ID: <418382.rc2158721435@nixpkgs.nixlore.dev>
In-Reply-To: <418382.patch.69fd391d62d8@nixpkgs.nixlore.dev>
References: <418382@nixpkgs.nixlore.dev> <418382.patch.69fd391d62d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418382#discussion_r2158721435
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librashader/package.nix b/pkgs/by-name/li/librashader/package.nix
> @@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {

Do we have to use `RUSTC_BOOTSTRAP = 1;` now?
