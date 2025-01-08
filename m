From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ollama: init at 0.8.1
Date: Wed, 08 Jan 2025 13:01:51 +0000
Message-ID: <344746.rc1907149208@nixpkgs.nixlore.dev>
In-Reply-To: <344746.rc1907138842@nixpkgs.nixlore.dev>
References: <344746@nixpkgs.nixlore.dev> <344746.rc1907138842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344746#discussion_r1907149208
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ollama/package.nix b/pkgs/by-name/ll/llm-ollama/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  dependencies = (
> +    with python3Packages;
> +    [
> +      click
> +      ollama
> +      pydantic
> +    ]
> +  );

Applied, forgot to run nixfmt before pushing, thank you!
