From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatjson5: fix missing_docs error
Date: Thu, 02 Jan 2025 21:43:55 +0000
Message-ID: <370124.rc1901286261@nixpkgs.nixlore.dev>
In-Reply-To: <370124.rc1900592944@nixpkgs.nixlore.dev>
References: <370124@nixpkgs.nixlore.dev> <370124.rc1900592944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370124#discussion_r1901286261
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/formatjson5/package.nix b/pkgs/by-name/fo/formatjson5/package.nix
> @@ -19,6 +20,13 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-Lredw/Fez+2U2++ShZcKTFCv8Qpai9YUvqvpGjG5W0o=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Oh that's a good point. I'll do that next time!

Thanks for the review and merge
