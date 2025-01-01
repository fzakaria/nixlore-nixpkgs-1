From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Wed, 01 Jan 2025 22:22:25 +0000
Message-ID: <367466.rc1900469188@nixpkgs.nixlore.dev>
In-Reply-To: <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1900469188
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,121 @@
> +{
> +  lib,

Sorry, final nit: `stdenv` should always come right after `lib`, no matter where it is used in the derivation.
