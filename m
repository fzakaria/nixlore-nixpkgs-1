From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:26:12 +0000
Message-ID: <369283.rc1902054254@nixpkgs.nixlore.dev>
In-Reply-To: <369283.r2529521597@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.r2529521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902054254
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/polylux.nix b/pkgs/development/typst-packages/polylux.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "polylux";
> +    rev = "v${version}";
> +    hash = "sha256-jErxl2s2xez2huUwpsT6N1pZANvuZMdIt4taFOurCtU=";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/andreasKroepelin/polylux";
> +    description = "A package for creating slides in Typst ";

```suggestion
    description = "A package for creating slides in Typst";
```
