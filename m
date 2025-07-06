From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 07:16:47 +0000
Message-ID: <422796.rc2188073635@nixpkgs.nixlore.dev>
In-Reply-To: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2188073635
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  leanclient = python3.pkgs.buildPythonPackage rec {
> +    pname = "leanclient";
> +    version = "0.1.12";
> +    pyproject = true;
> +
> +    src = python3.pkgs.fetchPypi {
> +      inherit pname version;
> +      sha256 = "sha256-yPALTn0WG9D6fT6jDInRt0y10/iyNIUuPEo42srLcIY=";

```suggestion
      hash = "sha256-yPALTn0WG9D6fT6jDInRt0y10/iyNIUuPEo42srLcIY=";
```
