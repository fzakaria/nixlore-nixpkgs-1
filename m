From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mihomo-party: 1.7.4 -> 1.7.5
Date: Mon, 16 Jun 2025 15:49:00 +0000
Message-ID: <414906.rc2150338319@nixpkgs.nixlore.dev>
In-Reply-To: <414906.patch.de01c86993b1@nixpkgs.nixlore.dev>
References: <414906@nixpkgs.nixlore.dev> <414906.patch.de01c86993b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414906#discussion_r2150338319
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
> @@ -16,7 +16,7 @@
>  
>  stdenv.mkDerivation rec {

Can we switch to `finalAttrs` while we are there?
