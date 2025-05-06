From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmctl: 1.14.7 -> 2.2.0
Date: Tue, 06 May 2025 12:52:21 +0000
Message-ID: <403384.rc2075409481@nixpkgs.nixlore.dev>
In-Reply-To: <403384.rc2072474262@nixpkgs.nixlore.dev>
References: <403384@nixpkgs.nixlore.dev> <403384.rc2072474262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403384#discussion_r2075409481
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
> @@ -35,36 +31,25 @@ buildGoModule rec {
>      installShellFiles
>    ];
>  
> -  # Trusted by this computer: no: x509: “cert-manager” certificate is not trusted
> -  doCheck = !stdenv.hostPlatform.isDarwin;

Fixed
