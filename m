From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devcontainer-cli: init at 0.53.0, nodePackages.node-pty: init at 1.0.0
Date: Tue, 28 Nov 2023 09:08:22 +0000
Message-ID: <267525.rc1407437837@nixpkgs.nixlore.dev>
In-Reply-To: <267525.rc1406885952@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev> <267525.rc1406885952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525#discussion_r1407437837
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer-cli/package.nix b/pkgs/by-name/de/devcontainer-cli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    inherit version;
> +  };
> +
> +  meta = with lib; {
> +    description = "CLI tool for working with vscode devcontainers";
> +    homepage = "https://github.com/devcontainers/cli";
> +    changelog = let
> +      versionWithoutDots = builtins.replaceStrings ["."] [""] version;

Slight mishap, forgot `${}`. I'll just inline it as in the suggestion below.
