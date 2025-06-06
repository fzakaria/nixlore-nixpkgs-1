From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 19:45:48 +0000
Message-ID: <413747.rc2132821622@nixpkgs.nixlore.dev>
In-Reply-To: <413747.rc2132740023@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.rc2132740023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132821622
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    click
> +    pyyaml
> +    tabulate
> +    ffmpeg-python
> +  ];
> +
> +  nativeCheckInputs = [
> +    coverage

wth, I swear I got a pytest error earlier when I removed coverage? Maybe it was because I was using `pytestFlags` instead of `disableTestPaths` or something? idk, but great--was able to remove.
