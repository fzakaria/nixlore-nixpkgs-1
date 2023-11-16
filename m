From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-manjari: init at 2.200
Date: Thu, 16 Nov 2023 14:45:51 +0000
Message-ID: <264540.rc1395820889@nixpkgs.nixlore.dev>
In-Reply-To: <264540.r1734587762@nixpkgs.nixlore.dev>
References: <264540@nixpkgs.nixlore.dev> <264540.r1734587762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264540#discussion_r1395820889
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/smc-manjari/default.nix b/pkgs/data/fonts/smc-manjari/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenvNoCC, fetchurl, truetype ? false }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "smc-manjari";
> +  version = "2.200";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/api/v4/projects/490109/jobs/artifacts/Version${version}/raw/build/manjari-Version${version}.tar.gz?job=build-tag";

I've seen Gitlab job artifacts disappear before, but I'm not sure what the policy on gitlab.com is. Probably okay to leave as is.
