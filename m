From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Sat, 16 Mar 2024 19:46:24 +0000
Message-ID: <294793.rc1527237969@nixpkgs.nixlore.dev>
In-Reply-To: <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev> <294793.patch.318332f5b6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#discussion_r1527237969
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    starlette
> +    websockets
> +    docutils
> +    black
> +  ];
> +
> +  meta = with lib; {
> +    description = "A reactive notebook for Python — run reproducible experiments, execute as a script, deploy as an app, and version with git.";

I think a better description should be chosen for this.
I like the one in `README.md` the most:
"A reactive Python notebook that's reproducible, git-friendly, and deployable as scripts or apps"

Also, descriptions should not have a period at the end.
