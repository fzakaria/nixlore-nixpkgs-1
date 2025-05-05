From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: arm64 and Darwin ZHF fixes
Date: Mon, 05 May 2025 08:18:41 +0000
Message-ID: <404240.rc2073029268@nixpkgs.nixlore.dev>
In-Reply-To: <404240.rc2073009419@nixpkgs.nixlore.dev>
References: <404240@nixpkgs.nixlore.dev> <404240.rc2073009419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404240#discussion_r2073029268
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
> @@ -67,9 +70,7 @@ stdenv.mkDerivation (rec {
>        ./disable-networking-tests.patch
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      (replaceVars ./fix-darwin-build.patch {
> -        libSystem = darwin.Libsystem;

Indeed, just saw the merge come across. Fixing it up.
