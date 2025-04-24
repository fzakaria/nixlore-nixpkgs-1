From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: fix version string
Date: Thu, 24 Apr 2025 15:07:52 +0000
Message-ID: <401443.rc2058671989@nixpkgs.nixlore.dev>
In-Reply-To: <401443.patch.4754bc1f2271@nixpkgs.nixlore.dev>
References: <401443@nixpkgs.nixlore.dev> <401443.patch.4754bc1f2271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401443#discussion_r2058671989
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
> @@ -103,7 +103,7 @@ buildGoModule (finalAttrs: {
>        Buildah.
>      '';
>      homepage = "https://werf.io";
> -    changelog = "https://github.com/werf/werf/releases/tag/${finalAttrs.src.rev}";
> +    changelog = "https://github.com/werf/werf/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/werf/werf/releases/tag/v${finalAttrs.version}";
```
