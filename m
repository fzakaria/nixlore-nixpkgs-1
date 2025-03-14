From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Fri, 14 Mar 2025 18:25:47 +0000
Message-ID: <389779.rc1996082179@nixpkgs.nixlore.dev>
In-Reply-To: <389779.patch.62eb900676cd@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.patch.62eb900676cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1996082179
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
> @@ -0,0 +1,265 @@
> [...]
> +      explanatory math videos, as seen in the videos of 3Blue1Brown on Youtube.
> +      This is the original version that is maintained by Grant Sanderson which is
> +      based on OpenGL.
> +    '';
> +    changelog = "https://3b1b.github.io/manim/development/changelog.html";
> +    homepage = "https://github.com/3b1b/manim";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Maybe you can add your name as a maintainer? If you dont want it, you can just add me, we shouldnt add an unmaintained package.
