From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Sun, 16 Jun 2024 17:56:45 +0000
Message-ID: <317258.rc1641934567@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1641934567
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    ln -s ${angle2} third_party/externals/angle2
> +    ln -s ${dng_sdk} third_party/externals/dng_sdk
> +    ln -s ${piex} third_party/externals/piex
> +    ln -s ${sfntly} third_party/externals/sfntly
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure

FYI: using `postConfigure` avoids having to add the hooks.
