From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ollama: init at 0.8.1
Date: Wed, 08 Jan 2025 13:02:05 +0000
Message-ID: <344746.rc1907149502@nixpkgs.nixlore.dev>
In-Reply-To: <344746.rc1907139332@nixpkgs.nixlore.dev>
References: <344746@nixpkgs.nixlore.dev> <344746.rc1907139332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344746#discussion_r1907149502
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ollama/package.nix b/pkgs/by-name/ll/llm-ollama/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  disabled = python3Packages.pythonOlder "3.8";
> +
> +  build-system = [
> +    python3Packages.setuptools
> +    # Follows the reasoning from https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1681586659 about including llm in build-system
> +    python3Packages.llm
> +  ];

Applied, forgot to run nixfmt before pushing, thank you!
