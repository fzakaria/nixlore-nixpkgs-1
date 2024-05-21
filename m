From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Tue, 21 May 2024 08:32:03 +0000
Message-ID: <312751.rc1607882038@nixpkgs.nixlore.dev>
In-Reply-To: <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1607882038
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      --fish $OUT_DIR/flawz.fish \
> +      --zsh $OUT_DIR/_flawz
> +
> +    # Clean up temporary directory
> +    rm -rf $OUT_DIR
> +  '';
> +
> +  meta = with lib; {

[Avoid `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
