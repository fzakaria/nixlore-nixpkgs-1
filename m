From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolhive: init at 0.0.47
Date: Fri, 27 Jun 2025 06:14:53 +0000
Message-ID: <420384.rc2170882899@nixpkgs.nixlore.dev>
In-Reply-To: <420384.rc2170771807@nixpkgs.nixlore.dev>
References: <420384@nixpkgs.nixlore.dev> <420384.rc2170771807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420384#discussion_r2170882899
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ToolHive is an open-source tool for deploying Model Context Protocol (MCP)
> +      servers with a focus on security and ease of use. It provides a CLI to
> +      discover and deploy MCP servers, run servers in isolated containers,
> +      manage server configurations, and auto-configure clients like GitHub Copilot.
> +    '';
> +    homepage = "https://github.com/stacklok/toolhive";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thrix ];

@acid-bong thank go reviewing,I thought I need to add it in another MR, readding
