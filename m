From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mwxml: 0.3.4 -> 0.3.5
Date: Sat, 01 Mar 2025 14:05:51 +0000
Message-ID: <381522.rc1976426315@nixpkgs.nixlore.dev>
In-Reply-To: <381522.patch.875148c924ab@nixpkgs.nixlore.dev>
References: <381522@nixpkgs.nixlore.dev> <381522.patch.875148c924ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381522#discussion_r1976426315
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwxml/default.nix b/pkgs/development/python-modules/mwxml/default.nix
> @@ -12,23 +11,14 @@
> [...]
> +    hash = "sha256-K/5c6BfX2Jo/jcKhCa3hCQ8PtWzqSFZ8xFqe1R/CSEs=";
>    };
>  
> -  patches = [
> -    # https://github.com/mediawiki-utilities/python-mwxml/pull/21
> -    (fetchpatch2 {
> -      name = "nose-to-pytest.patch";
> -      url = "https://github.com/mediawiki-utilities/python-mwxml/compare/2b477be6aa9794064d03b5be38c7759d1570488b...71bbfd2b309e0720a34a4e783b71169aebc571ef.patch";

(note for next time: when using `fetchpatch2` with Github urls, you must add `?full_index=1` to get a stable hash)
