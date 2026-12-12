From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: 4.2.3 -> 4.3.0
Date: Sat, 12 Dec 2026 11:27:16 +0000
Message-ID: <597494.rc4898293151@nixpkgs.nixlore.dev>
In-Reply-To: <597494.rc4898287008@nixpkgs.nixlore.dev>
References: <597494@nixpkgs.nixlore.dev> <597494.rc4898287008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597494#discussion_r4898293151
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212112716.lREHHdkidPoLiADJ9GEd-9TSBNGV8DV53o1aDnaRgWU@z>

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

If the code is not on Github yet, the dev team should be notified.
