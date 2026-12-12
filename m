From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: 4.2.3 -> 4.3.0
Date: Sat, 12 Dec 2026 11:25:09 +0000
Message-ID: <597494.rc4898287008@nixpkgs.nixlore.dev>
In-Reply-To: <597494.patch.b018d17283ba@nixpkgs.nixlore.dev>
References: <597494@nixpkgs.nixlore.dev> <597494.patch.b018d17283ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597494#discussion_r4898287008
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212112509.R-uDt4pKMo9plVDRnOfMrriHB13GwIEP1PRElNmhbBU@z>

> diff --git a/pkgs/by-name/ko/kore/package.nix b/pkgs/by-name/ko/kore/package.nix
> @@ -11,26 +10,13 @@
> [...]
> +  version = "4.3.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "jorisvink";
> -    repo = "kore";
> -    rev = finalAttrs.version;
> -    sha256 = "sha256-p0M2P02xwww5EnT28VnEtj5b+/jkPW3YkJMuK79vp4k=";
> +  src = fetchurl {

This should still be the Github repo
