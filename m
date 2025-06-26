From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove maintainers with deleted GitHub accounts
Date: Thu, 26 Jun 2025 11:14:08 +0000
Message-ID: <418024.rc2168820642@nixpkgs.nixlore.dev>
In-Reply-To: <418024.r2961713575@nixpkgs.nixlore.dev>
References: <418024@nixpkgs.nixlore.dev> <418024.r2961713575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418024#discussion_r2168820642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textsnatcher/package.nix b/pkgs/by-name/te/textsnatcher/package.nix
> @@ -61,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://textsnatcher.rf.gd/";
>      changelog = "https://github.com/RajSolai/TextSnatcher/releases/tag/v${finalAttrs.version}";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ galaxy ];

Seems like this maintainer is not removed from the maintainer list here. Left-over?
