From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Sat, 03 Aug 2024 11:46:22 +0000
Message-ID: <331862.rc1702718710@nixpkgs.nixlore.dev>
In-Reply-To: <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702718710
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  passthru = {
> +    sources =
> +      let
> +        base_url = "https://github.com/gitkraken/gk-cli/releases/download/v${finalAttrs.version}/gk_${finalAttrs.version}_";
> +      in
> +      {
> +        aarch32-linux = fetchzip {
> +          # i don't know which kind of ARM it is

i will remove this when i will squash before the merge

but i would like to know how to know which kind of ARM it is
