From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube-viewer: clean up package a bit
Date: Wed, 18 Sep 2024 15:18:00 +0000
Message-ID: <342146.rc1765264418@nixpkgs.nixlore.dev>
In-Reply-To: <342146.rc1760511659@nixpkgs.nixlore.dev>
References: <342146@nixpkgs.nixlore.dev> <342146.rc1760511659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342146#discussion_r1765264418
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube-viewer/package.nix b/pkgs/by-name/pe/peertube-viewer/package.nix
> @@ -23,5 +22,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://gitlab.com/peertube-viewer/peertube-viewer-rs";
>      license = licenses.agpl3Only;
>      maintainers = with maintainers; [ haruki7049 ];
> +    mainProgram = peertube-viewer-rs;

Woops! Fixed.
