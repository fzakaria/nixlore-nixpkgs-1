From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swww: 0.10.0-unstable-2025-05-27 -> 0.10.1
Date: Sat, 31 May 2025 14:42:22 +0000
Message-ID: <412629.rc2117915992@nixpkgs.nixlore.dev>
In-Reply-To: <412629.patch.976e5cb464a4@nixpkgs.nixlore.dev>
References: <412629@nixpkgs.nixlore.dev> <412629.patch.976e5cb464a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412629#discussion_r2117915992
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
> @@ -13,19 +13,17 @@
> [...]
> -  # Fixes build for locating wayland.xml, go back to regular tagged releases at next version bump
> -  # https://codeberg.org/LGFae/waybackend/issues/2
>    src = fetchFromGitHub {
>      owner = "LGFae";
>      repo = "swww";
> -    rev = "800619eb70c0f4293a5b449103f55a0a3cfe2963";
> -    hash = "sha256-zkw1r2mmICkplgXTyN6GckTy0XEBAEoz4H1VQuP8eMU=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
