From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph: init at 0.1.9 python3Packages.langgraph-sdk: init at 0.1.26 langgraph-cli: init at 0.1.49
Date: Sat, 20 Jul 2024 18:01:38 +0000
Message-ID: <328540.rc1685512224@nixpkgs.nixlore.dev>
In-Reply-To: <328540.rc1685280116@nixpkgs.nixlore.dev>
References: <328540@nixpkgs.nixlore.dev> <328540.rc1685280116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328540#discussion_r1685512224
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/langgraph/package.nix b/pkgs/by-name/la/langgraph/package.nix
> @@ -0,0 +1,3 @@
> +{ python3Packages }:
> +
> +python3Packages.toPythonApplication python3Packages.langgraph-cli

I did have to fix an issue where the interactive rebase added both langgraph and langgraph-cli to the package (just fixed and force pushed). I'll add @mweinelt to the reviewers.

Thanks for all your help. I learned so much in this process. (Keeping up with the repo-wide changes -- whooo!)
