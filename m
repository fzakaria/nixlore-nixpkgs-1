From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ks: init at 0.0.4
Date: Tue, 21 May 2024 09:35:15 +0000
Message-ID: <312401.rc1607982557@nixpkgs.nixlore.dev>
In-Reply-To: <312401.rc1607957111@nixpkgs.nixlore.dev>
References: <312401@nixpkgs.nixlore.dev> <312401.rc1607957111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312401#discussion_r1607982557
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ks/package.nix b/pkgs/by-name/ks/ks/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    mainProgram = "ks";
> +    homepage = "https://github.com/loteoo/ks";
> +    description = "Command-line secrets manager powered by macOS keychains";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ivankovnatsky ];
> +    platform = lib.platforms.darwin;

You can check the ofborg log for the failing job by following the link from the ❌ job on your previous [commit](https://github.com/NixOS/nixpkgs/commit/4b56de9450627d3daf25343fe7724d0ee36e1eb9): https://gist.github.com/GrahamcOfBorg/42df16c9ec93f97612757c02d941c9c9
