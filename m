From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove some deprecated/unmaintained packages
Date: Tue, 24 Jun 2025 22:41:28 +0000
Message-ID: <357086.rc2165064252@nixpkgs.nixlore.dev>
In-Reply-To: <357086.rc2165037471@nixpkgs.nixlore.dev>
References: <357086@nixpkgs.nixlore.dev> <357086.rc2165037471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357086#discussion_r2165064252
X-GitHub-Login: lassulus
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

Ah, this was an old commit I carried around in my nixpkgs fork, probably from years ago. I just wanted to reduce the drift between my fork and upstream and this package was removed there (probably because I maintained it but removed it at some point). Sorry for the remove, should have probably realized by rebasing, that there are more maintainers than just me
