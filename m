From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-mcp: init at 0.7.1
Date: Wed, 09 Dec 2026 12:42:26 +0000
Message-ID: <596104.rc4856619720@nixpkgs.nixlore.dev>
In-Reply-To: <596104@nixpkgs.nixlore.dev>
References: <596104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596104#discussion_r4856619720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209124226.dJfDavsvfCfQxAy_fuA5D5UgxDG1fSRK_tfoeMcoVnw@z>

> diff --git a/pkgs/by-name/pa/paperlessMCP/package.nix b/pkgs/by-name/pa/paperlessMCP/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "0.7.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "barryw";
> +    repo = "PaperlessMCP";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
