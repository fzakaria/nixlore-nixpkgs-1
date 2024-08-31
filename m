From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: init at 1.3.0
Date: Sat, 31 Aug 2024 18:47:45 +0000
Message-ID: <309006.rc1739903876@nixpkgs.nixlore.dev>
In-Reply-To: <309006.rc1739903494@nixpkgs.nixlore.dev>
References: <309006@nixpkgs.nixlore.dev> <309006.rc1739903494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309006#discussion_r1739903876
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  boost,
> +  cmake,
> +  gtest,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "DRAGMAP";

Upstream project is in uppercase : see https://github.com/Illumina/DRAGMAP https://gatk.broadinstitute.org/hc/en-us/articles/4410953761563-Introducing-DRAGMAP-the-new-genome-mapper-in-DRAGEN-GATK.
Do you prefer it to be lowercase ?
