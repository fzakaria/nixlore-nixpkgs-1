From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpat: init at 1.3.0
Date: Sat, 09 Aug 2025 21:27:28 +0000
Message-ID: <384907.rc2264982718@nixpkgs.nixlore.dev>
In-Reply-To: <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
References: <384907@nixpkgs.nixlore.dev> <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384907#discussion_r2264982718
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpat/package.nix b/pkgs/by-name/mc/mcpat/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "mcpat";
> +    tag = "v${version}";
> +    hash = "sha256-sr7H2vBOTyI59d3itVNqRVy1fR/83ZrTGl5s4I+g0Tw=";
> +  };
> +
> +  patches = [ ./64bit.patch ];
> +
> +  buildPhase = ''

```suggestion
  buildPhase = ''
```
add preBuild postBuild
