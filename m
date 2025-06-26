From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove maintainers with deleted GitHub accounts
Date: Thu, 26 Jun 2025 13:03:08 +0000
Message-ID: <418024.rc2169022429@nixpkgs.nixlore.dev>
In-Reply-To: <418024.rc2168820642@nixpkgs.nixlore.dev>
References: <418024@nixpkgs.nixlore.dev> <418024.rc2168820642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418024#discussion_r2169022429
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textsnatcher/package.nix b/pkgs/by-name/te/textsnatcher/package.nix
> @@ -61,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://textsnatcher.rf.gd/";
>      changelog = "https://github.com/RajSolai/TextSnatcher/releases/tag/v${finalAttrs.version}";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ galaxy ];

Fixed. (They were originally removed in this PR, but re-added per https://github.com/NixOS/nixpkgs/pull/418024#issuecomment-2986375724)
