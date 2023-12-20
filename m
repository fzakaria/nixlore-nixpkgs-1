From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Wed, 20 Dec 2023 17:33:37 +0000
Message-ID: <274862.rc1433001082@nixpkgs.nixlore.dev>
In-Reply-To: <274862.r1791359890@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev> <274862.r1791359890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#discussion_r1433001082
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/psychopy/default.nix b/pkgs/applications/science/psychopy/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    opencv4
> +    python-vlc
> +    xlib
> +    tables
> +    javascripthon
> +    pyparallel
> +    ffpyplayer
> +  ] ++ [

this `] ++ [` is unnecessary.
