From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpp-fcl -> coal: 2.4.5 -> 3.0.0
Date: Fri, 13 Dec 2024 15:38:18 +0000
Message-ID: <357705.rc1884117878@nixpkgs.nixlore.dev>
In-Reply-To: <357705.patch.eb1b38d147a5@nixpkgs.nixlore.dev>
References: <357705@nixpkgs.nixlore.dev> <357705.patch.eb1b38d147a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357705#discussion_r1884117878
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
> @@ -15,15 +16,14 @@
> [...]
> -    owner = "humanoid-path-planner";
> -    repo = "hpp-fcl";
> -    rev = "v${finalAttrs.version}";
> -    fetchSubmodules = true;
> -    hash = "sha256-0OORdtT7vMpvK3BPJvtvuLcz0+bfu1+nVvzs3y+LyQw=";
> +    owner = "coal-library";
> +    repo = "coal";
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
You can use the new `tag` argument now. Not a blocker though.
