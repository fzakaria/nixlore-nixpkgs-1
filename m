From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.autosub: init at 2021-06-29
Date: Sun, 17 Nov 2024 21:44:28 +0000
Message-ID: <356158.rc1845659866@nixpkgs.nixlore.dev>
In-Reply-To: <356158.patch.8a8e34934205@nixpkgs.nixlore.dev>
References: <356158@nixpkgs.nixlore.dev> <356158.patch.8a8e34934205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356158#discussion_r1845659866
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/autosub.nix b/pkgs/applications/video/mpv/scripts/autosub.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "davidde";
> +    repo = "mpv-autosub";
> +    rev = "35115355bd339681f97d067538356c29e5b14afa";
> +    hash = "sha256-BKT/Tzwl5ZA4fbdc/cxz0+CYc1zyY/KOXc58x5GYow0=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };

Put this right before `meta`.
