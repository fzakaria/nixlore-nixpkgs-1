From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 07:19:31 +0000
Message-ID: <422796.rc2188078060@nixpkgs.nixlore.dev>
In-Reply-To: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2188078060
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  };
> +
> +  mcp = python3.pkgs.mcp.overridePythonAttrs (old: rec {
> +    version = "1.10.0";
> +    src = python3.pkgs.fetchPypi {
> +      pname = "mcp";
> +      inherit version;
> +      sha256 = "sha256-kfsWI8P68UV3Yj0UdV0yE9uDfF2l2uhQaeG1kSTL4Ok=";

```suggestion
      hash = "sha256-kfsWI8P68UV3Yj0UdV0yE9uDfF2l2uhQaeG1kSTL4Ok=";
```
