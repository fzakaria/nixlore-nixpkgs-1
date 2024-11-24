From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgnt: 2.14.3 -> 2.14.4-dev
Date: Sun, 24 Nov 2024 18:41:24 +0000
Message-ID: <355043.rc1855510827@nixpkgs.nixlore.dev>
In-Reply-To: <355043.patch.f64a3cb81fa0@nixpkgs.nixlore.dev>
References: <355043@nixpkgs.nixlore.dev> <355043.patch.f64a3cb81fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355043#discussion_r1855510827
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgnt/package.nix b/pkgs/by-name/li/libgnt/package.nix
> @@ -6,13 +6,13 @@
>  }:
>  stdenv.mkDerivation rec {
>    pname = "libgnt";
> -  version = "2.14.3";
> +  version = "2.14.4-dev";

Is this a permanent version? Or some kind of nightly release?
