From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: v0.0.28 -> v0.0.29
Date: Wed, 06 Dec 2023 15:15:45 +0000
Message-ID: <272322.rc1417491443@nixpkgs.nixlore.dev>
In-Reply-To: <272322.rc1416465197@nixpkgs.nixlore.dev>
References: <272322@nixpkgs.nixlore.dev> <272322.rc1416465197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272322#discussion_r1417491443
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -28,37 +28,38 @@
> [...]
> -    libXcursor
> -    libXi
> -    libXrandr
> -    libxcb
> -  ] ++ lib.optionals withWayland [
> -    wayland
> -  ];
> +  rlinkLibs =

Put that formatting in a separate commit.
