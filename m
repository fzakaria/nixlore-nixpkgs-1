From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.fontbakery: fix dependecies
Date: Fri, 26 Jul 2024 18:04:31 +0000
Message-ID: <330084.rc1693431435@nixpkgs.nixlore.dev>
In-Reply-To: <330084.rc1692916843@nixpkgs.nixlore.dev>
References: <330084@nixpkgs.nixlore.dev> <330084.rc1692916843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330084#discussion_r1693431435
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dependencies = [
> +    fonttools
> +    typing-extensions
> +    ufonormalizer
> +    ufolib2
> +    defcon
> +  ];
> +

Sure
