From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.apt: init at 2.8.0
Date: Sat, 24 Aug 2024 14:49:06 +0000
Message-ID: <337023.rc1730009813@nixpkgs.nixlore.dev>
In-Reply-To: <337023.patch.ec0b212f625d@nixpkgs.nixlore.dev>
References: <337023@nixpkgs.nixlore.dev> <337023.patch.ec0b212f625d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337023#discussion_r1730009813
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apt/default.nix b/pkgs/development/python-modules/apt/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    apt
> +    dpkg
> +  ];
> +
> +  nativeBuildInputs = [
> +    apt
> +    dpkg
> +  ];

Are they needed as both build- and native inputs?  If so, a comment explaining it might be helpful, and maybe testing whether cross-compilation works.
