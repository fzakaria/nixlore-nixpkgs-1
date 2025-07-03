From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolhive: init at 0.0.47
Date: Thu, 03 Jul 2025 04:34:10 +0000
Message-ID: <420384.rc2181664873@nixpkgs.nixlore.dev>
In-Reply-To: <420384.patch.00cc60953c18@nixpkgs.nixlore.dev>
References: <420384@nixpkgs.nixlore.dev> <420384.patch.00cc60953c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420384#discussion_r2181664873
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      ToolHive is an open-source tool for deploying Model Context Protocol (MCP)
> +      servers with a focus on security and ease of use. It provides a CLI to
> +      discover and deploy MCP servers, run servers in isolated containers,
> +      manage server configurations, and auto-configure clients like GitHub Copilot.
> +    '';
> +    homepage = "https://github.com/stacklok/toolhive";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thrix ];

Forgot one thang

```suggestion
  meta = {
    description = "Run any MCP server — securely, instantly, anywhere";
    longDescription = ''
      ToolHive is an open-source tool for deploying Model Context Protocol (MCP)
      servers with a focus on security and ease of use. It provides a CLI to
      discover and deploy MCP servers, run servers in isolated containers,
      manage server configurations, and auto-configure clients like GitHub Copilot.
    '';
    homepage = "https://github.com/stacklok/toolhive";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ thrix ];
```
