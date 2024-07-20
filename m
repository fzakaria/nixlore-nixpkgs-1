From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph: init at 0.1.9 python3Packages.langgraph-sdk: init at 0.1.26 langgraph-cli: init at 0.1.49
Date: Sat, 20 Jul 2024 17:51:18 +0000
Message-ID: <328540.rc1685510828@nixpkgs.nixlore.dev>
In-Reply-To: <328540.rc1685280116@nixpkgs.nixlore.dev>
References: <328540@nixpkgs.nixlore.dev> <328540.rc1685280116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328540#discussion_r1685510828
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/langgraph/package.nix b/pkgs/by-name/la/langgraph/package.nix
> @@ -0,0 +1,3 @@
> +{ python3Packages }:
> +
> +python3Packages.toPythonApplication python3Packages.langgraph-cli

Thank you ! Everything seems to LGTM, but I wish I could have the input of @mweinelt on this too.
