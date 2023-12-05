From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lpd8editor: init at v0.0.16
Date: Tue, 05 Dec 2023 02:46:42 +0000
Message-ID: <264389.rc1414784855@nixpkgs.nixlore.dev>
In-Reply-To: <264389.patch.668812e47087@nixpkgs.nixlore.dev>
References: <264389@nixpkgs.nixlore.dev> <264389.patch.668812e47087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264389#discussion_r1414784855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lpd8editor/default.nix b/pkgs/applications/audio/lpd8editor/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    alsa-lib
> +    git
> +    qt5.wrapQtAppsHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A linux editor for the Akai LPD8";
> +    homepage = "git@github.com:charlesfleche/lpd8editor.git";

Should be an https URL
