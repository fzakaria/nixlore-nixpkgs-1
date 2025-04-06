From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: init at 0.1.0
Date: Sun, 06 Apr 2025 07:47:36 +0000
Message-ID: <396428.rc2030070399@nixpkgs.nixlore.dev>
In-Reply-To: <396428.rc2030000584@nixpkgs.nixlore.dev>
References: <396428@nixpkgs.nixlore.dev> <396428.rc2030000584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396428#discussion_r2030070399
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-mcp-server/package.nix b/pkgs/by-name/gi/github-mcp-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  meta = {
> +    description = "GitHub's official MCP Server";
> +    homepage = "https://github.com/github/github-mcp-server";

Fixed, thanks!
