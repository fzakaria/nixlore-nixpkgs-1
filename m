From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Mon, 17 Jun 2024 20:25:02 +0000
Message-ID: <320463.rc1643393253@nixpkgs.nixlore.dev>
In-Reply-To: <320463.r2123841335@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev> <320463.r2123841335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#discussion_r1643393253
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fish-lsp/default.nix b/pkgs/development/tools/language-servers/fish-lsp/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  fixup-yarn-lock,
> +  fetchFromGitHub,
> +  yarn,
> +  fish,
> +  nodejs,
> +  ...
> +}: let
> +  rev = "1.0.6";

```suggestion
  version = "1.0.6";
```
