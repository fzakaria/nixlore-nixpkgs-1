From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: 4.2.3 -> 4.3.0
Date: Sat, 12 Dec 2026 16:00:21 +0000
Message-ID: <597494.rc4899321783@nixpkgs.nixlore.dev>
In-Reply-To: <597494.rc4898287008@nixpkgs.nixlore.dev>
References: <597494@nixpkgs.nixlore.dev> <597494.rc4898287008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597494#discussion_r4899321783
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212160021.6-0x7qgNsMQbw1rkieK7PzyiA-Uwhex2u4V894EbNzw@z>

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

Done. Left a message on their Discord.
