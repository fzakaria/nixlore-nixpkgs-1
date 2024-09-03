From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Tue, 03 Sep 2024 03:53:44 +0000
Message-ID: <339136.rc1741394087@nixpkgs.nixlore.dev>
In-Reply-To: <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev> <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#discussion_r1741394087
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    changelog = "https://github.com/plotly/Kaleido/releases";
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-linux"
> +      "aaarch64-darwin"
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]; # Trust me, I'm not happy. But after literal hours of trying to reverse-engineer their build system and getting nowhere, I'll use the stupid binaries >:(

This is the third attempt, as far as I know, but no one has been able to build it from the source.😢
