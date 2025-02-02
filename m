From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Sun, 02 Feb 2025 20:31:31 +0000
Message-ID: <378111.rc1938573853@nixpkgs.nixlore.dev>
In-Reply-To: <378111.rc1938573500@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev> <378111.rc1938573500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#discussion_r1938573853
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    description = "Open-source, extensible AI agent that goes beyond code suggestions - install, execute, edit, and test with any LLM";
> +    homepage = "https://github.com/block/goose";
> +    mainProgram = "goose";
> +    license = with lib.licenses; [
> +      asl20
> +      unfree
> +    ];
> +    maintainers = with lib.maintainers; [ ];

If you aren't in the maintainers file, make that change as an additional commit (so two commits total).
