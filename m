From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argocd: 2.14.10 -> 2.14.11
Date: Sun, 04 May 2025 09:41:37 +0000
Message-ID: <402029.rc2072570559@nixpkgs.nixlore.dev>
In-Reply-To: <402029.rc2072566783@nixpkgs.nixlore.dev>
References: <402029@nixpkgs.nixlore.dev> <402029.rc2072566783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402029#discussion_r2072570559
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -27,6 +28,7 @@ buildGoModule rec {
>    ldflags =
>      let
>        package_url = "github.com/argoproj/argo-cd/v2/common";
> +      kubectl_version = builtins.getEnv "KUBECTL_VERSION";

also I did some basic testing on the binary and posted the screenshots above: https://github.com/NixOS/nixpkgs/pull/402029#issuecomment-2832209127
