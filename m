From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Sat, 24 May 2025 21:02:01 +0000
Message-ID: <407400.rc2105927438@nixpkgs.nixlore.dev>
In-Reply-To: <407400.patch.b5994b17024c@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev> <407400.patch.b5994b17024c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#discussion_r2105927438
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
> @@ -1055,8 +1074,7 @@
>        "kwallet",
>        "kwidgetsaddons",
>        "kwindowsystem",
> -      "kxmlgui",
> -      "phonon"

Juk also stopped building, but only `phonon` seems missing.
