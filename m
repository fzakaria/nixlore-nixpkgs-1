From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki-bin: 24.04.2 -> 24.06.3
Date: Mon, 01 Jul 2024 10:55:19 +0000
Message-ID: <323777.rc1660862214@nixpkgs.nixlore.dev>
In-Reply-To: <323777.patch.618405e587ea@nixpkgs.nixlore.dev>
References: <323777@nixpkgs.nixlore.dev> <323777.patch.618405e587ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323777#discussion_r1660862214
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -15,22 +15,22 @@
> [...]
> -  version = "24.06.2";
> +  version = "24.06.3";
>  
>    sources = {
>      linux = fetchurl {
>        url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-linux-qt6.tar.zst";
> -      sha256 = "sha256-A7/R7nQUt0L4fKFadPvKyi1sCEUIXcOZSW+Yr1ty63c=";
> +      sha256 = "sha256-/oyQy4QHU9DCqYplcuINy5y0d2/n+fJCpgwNDURguYU=";

```suggestion
      hash = "sha256-/oyQy4QHU9DCqYplcuINy5y0d2/n+fJCpgwNDURguYU=";
```

hash is preferred for SRI notation https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-fetchers-fetchurl
