From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Mon, 09 Sep 2024 09:20:12 +0000
Message-ID: <340606.rc1749905294@nixpkgs.nixlore.dev>
In-Reply-To: <340606.rc1749583800@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.rc1749583800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1749905294
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  kpackage,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "krohnkite";
> +  version = "0.9.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Ben9986/krohnkite/releases/download/${finalAttrs.version}/krohnkite-${finalAttrs.version}.kwinscript";

git shenanigans sorry, I used the wrong stash. Will change to upstream. The `.kwinscript` file isn't in the source tree but is in the releases. Is there a better way to fetch a  file from a release tag?
