From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-ollama: 0.8.2 -> 0.9.1
Date: Fri, 14 Mar 2025 21:17:24 +0000
Message-ID: <387600.rc1996297855@nixpkgs.nixlore.dev>
In-Reply-To: <387600.rc1996238611@nixpkgs.nixlore.dev>
References: <387600@nixpkgs.nixlore.dev> <387600.rc1996238611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387600#discussion_r1996297855
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
> @@ -60,6 +59,7 @@ buildPythonPackage rec {
>    passthru.tests = {
>      llm-plugin = callPackage ./tests/llm-plugin.nix { };
>    };
> +  passthru.updateScript = nix-update-script { };

Oh, very interesting, thank you for bringing this up! I removed `updateScript` then.
