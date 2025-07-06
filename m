From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 07:49:38 +0000
Message-ID: <422796.rc2188087943@nixpkgs.nixlore.dev>
In-Reply-To: <422796.r2991061688@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.r2991061688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2188087943
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openai-agents/package.nix b/pkgs/by-name/op/openai-agents/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "openai-agents";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "openai";
> +    repo = "openai-agents-python";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
