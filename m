From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove some deprecated/unmaintained packages
Date: Tue, 24 Jun 2025 22:20:05 +0000
Message-ID: <357086.rc2165037471@nixpkgs.nixlore.dev>
In-Reply-To: <357086.patch.cf5d8bd81d87@nixpkgs.nixlore.dev>
References: <357086@nixpkgs.nixlore.dev> <357086.patch.cf5d8bd81d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357086#discussion_r2165037471
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
> @@ -1,112 +0,0 @@
> [...]
> -    '';
> -    homepage = "https://www.electroncash.org/";
> -    platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [
> -      lassulus
> -      nyanloutre
> -      oxalica
> -    ];

@Lassulus You are removing a package without cc'ing its maintainers (me), while claiming it's unmaintained. It does not seem to be a standard practice. I just know it after my system update fails to evaluate.

If you mean the upstream lacks of activities, please show proofs. It's indeed not that active recently, but [the last commit](https://github.com/Electron-Cash/Electron-Cash) is only 4mo ago, which seems fine to me.

cc @nyanloutre
