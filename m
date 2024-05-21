From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Tue, 21 May 2024 08:33:00 +0000
Message-ID: <312751.rc1607883609@nixpkgs.nixlore.dev>
In-Reply-To: <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1607883609
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # Clean up temporary directory
> +    rm -rf $OUT_DIR
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Terminal UI for browsing CVEs";
> +    longDescription = ''
> +      flawz is a Terminal User Interface (TUI) for browsing the security vulnerabilities (also known as CVEs).

Does this really add much to the short description?
