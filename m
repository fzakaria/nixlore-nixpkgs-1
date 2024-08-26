From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove gebner
Date: Mon, 26 Aug 2024 14:43:15 +0000
Message-ID: <337292.rc1731358058@nixpkgs.nixlore.dev>
In-Reply-To: <337292.patch.ce42b3c580f5@nixpkgs.nixlore.dev>
References: <337292@nixpkgs.nixlore.dev> <337292.patch.ce42b3c580f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337292#discussion_r1731358058
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
> @@ -61,6 +61,6 @@ mkDerivation rec {
>      homepage = "https://github.com/Ultimaker/Cura";
>      license = licenses.lgpl3Plus;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ abbradar gebner ];

Did you intend to remove more maintainers than just `gebner`? There seem to be many unnecessary maintainer removals.
