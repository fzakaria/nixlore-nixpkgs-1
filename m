From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Sun, 11 May 2025 22:36:51 +0000
Message-ID: <404699.rc2083638786@nixpkgs.nixlore.dev>
In-Reply-To: <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2083638786
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      eigen
> +      hidapi
> +      libopus
> +      libpulseaudio
> +      portaudio
> +      rtaudio
> +    ]
> +    ++ (with kdePackages; [

A small nitpick: pedantically, libraries coming from a Qt 6 installation are in `qt6` (e.g. `qt6.qtbase`), while `qcustomplot` is in `qt6Packages`.
