From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlfut: 1.6.2 -> 1.6.4
Date: Mon, 19 May 2025 19:36:39 +0000
Message-ID: <408459.rc2096365565@nixpkgs.nixlore.dev>
In-Reply-To: <408459.patch.84f68ad674bf@nixpkgs.nixlore.dev>
References: <408459@nixpkgs.nixlore.dev> <408459.patch.84f68ad674bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408459#discussion_r2096365565
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smlfut/package.nix b/pkgs/by-name/sm/smlfut/package.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation rec {

great time to do the `(finalAttrs:` song & dance
