From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconf: refactor
Date: Mon, 30 Sep 2024 18:52:05 +0000
Message-ID: <345495.rc1781602612@nixpkgs.nixlore.dev>
In-Reply-To: <345495.patch.84baefda97b8@nixpkgs.nixlore.dev>
References: <345495@nixpkgs.nixlore.dev> <345495.patch.84baefda97b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345495#discussion_r1781602612
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconf/package.nix b/pkgs/by-name/kc/kconf/package.nix
> @@ -14,14 +18,25 @@ buildGoModule rec {
> [...]
> +
>    meta = with lib; {
>      description = "Opinionated command line tool for managing multiple kubeconfigs";
>      mainProgram = "kconf";
>      homepage = "https://github.com/particledecay/kconf";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ thmzlt ];
> +    maintainers = with maintainers; [thmzlt sailord vinetos];

```suggestion
    maintainers = with maintainers; [ thmzlt sailord vinetos];
```
