From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Sat, 15 Mar 2025 11:29:54 +0000
Message-ID: <389779.rc1996784978@nixpkgs.nixlore.dev>
In-Reply-To: <389779.patch.62eb900676cd@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.patch.62eb900676cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1996784978
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +  nativeCheckInputs = [
> +    ffmpeg
> +    manim-tinytex
> +    pytest-cov-stub
> +    pytest-xdist
> +    pytestCheckHook
> +    versionCheckHook
> +  ];

you can remove nativeCheckInputs now
