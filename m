From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Tue, 06 May 2025 17:01:08 +0000
Message-ID: <403417.rc2075912483@nixpkgs.nixlore.dev>
In-Reply-To: <403417.rc2074224246@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev> <403417.rc2074224246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#discussion_r2075912483
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/korrect/package.nix b/pkgs/by-name/ko/korrect/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "korrect";
> +  version = "0.1.1";
> +
> +  src = fetchCrate {

Upstream preferred I fetch from Crate, as he feels that this allows him to treat gitlab tags and releases more like a staging ground for experiments, while crates are his official releases. So no real reason, just upstreams preference.
