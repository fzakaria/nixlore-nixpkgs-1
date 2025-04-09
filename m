From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bezier: init at 2024.6.20
Date: Wed, 09 Apr 2025 23:03:35 +0000
Message-ID: <396039.rc2036250234@nixpkgs.nixlore.dev>
In-Reply-To: <396039.rc2036102549@nixpkgs.nixlore.dev>
References: <396039@nixpkgs.nixlore.dev> <396039.rc2036102549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396039#discussion_r2036250234
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      gfortran
> +    ];
> +  };
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Helper for Bézier Curves, Triangles, and Higher Order Objects";

I'm unsure if I should be pointing to the latest github release or the website. I've added the website for now
