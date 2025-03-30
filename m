From: "EarthGman" <EarthGman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutentr: init at 0.3.3
Date: Sun, 30 Mar 2025 05:07:32 +0000
Message-ID: <394476.rc2020066498@nixpkgs.nixlore.dev>
In-Reply-To: <394476.rc2020063118@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev> <394476.rc2020063118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476#discussion_r2020066498
X-GitHub-Login: EarthGman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  buildInputs = with libsForQt5.qt5; [
> +    qtbase
> +  ];
> +
> +  buildPhase = ''
> +    qmake

I'm not sure either, but I added the pre and post build hooks.

If one does exist and it is needed let me know.
