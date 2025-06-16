From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea-mcp-server: init at 0.2.0 and add conneroisu as maintainer
Date: Mon, 16 Jun 2025 15:23:18 +0000
Message-ID: <414358.rc2150286451@nixpkgs.nixlore.dev>
In-Reply-To: <414358.rc2150158868@nixpkgs.nixlore.dev>
References: <414358@nixpkgs.nixlore.dev> <414358.rc2150158868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414358#discussion_r2150286451
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-mcp-server/package.nix b/pkgs/by-name/gi/gitea-mcp-server/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      interaction capabilities for developers and tools.
> +
> +      This server allows LLMs to interact with Gitea repositories, issues, pull
> +      requests, and other Gitea features through structured API interactions.
> +    '';
> +    homepage = "https://gitea.com/gitea/gitea-mcp";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

if it runs on all platforms (linux-aarch64, linux-amd64, darwin....), you dont need to specify the platform.
