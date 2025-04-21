From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-ninja: 0.2.0.2 -> 0.2.0.2-unstable-2025-03-09
Date: Mon, 21 Apr 2025 05:36:20 +0000
Message-ID: <400376.rc2051979753@nixpkgs.nixlore.dev>
In-Reply-To: <400376.patch.266ecbb7569c@nixpkgs.nixlore.dev>
References: <400376@nixpkgs.nixlore.dev> <400376.patch.266ecbb7569c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400376#discussion_r2051979753
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-ninja/package.nix b/pkgs/by-name/xd/xdg-ninja/package.nix
> @@ -5,17 +5,18 @@
>    makeWrapper,
>    jq,
>    glow,
> +  nix-update-script,
>  }:
>  
>  stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation {
```
Since we no longer need `version` for `rev`, we can remove the `rec`.
