From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 21:45:54 +0000
Message-ID: <333700.rc1712749658@nixpkgs.nixlore.dev>
In-Reply-To: <333700.patch.5889366f368e@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.patch.5889366f368e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712749658
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "keshavbhatt";
> +    repo = "whatsie";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-fbbyh8Q1jbKY+4ZEexDvIrhdcP+uCYAnhtUQsSqS0jw=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/src";

```suggestion

  sourceRoot = "${finalAttrs.src.name}/src";
```
