From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Fri, 17 Jan 2025 10:02:09 +0000
Message-ID: <350065.rc1919858130@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r1919858130
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildDotnetModule (finalAttrs: {
> +  pname = "Shoko";
> +  version = "5.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ShokoAnime";
> +    repo = "ShokoServer";
> +    rev = "refs/tags/v${finalAttrs.version}";

Nit
```suggestion
    tag = "v${finalAttrs.version}";
```
