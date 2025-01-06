From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] candy-icons: add passthru.updateScript
Date: Mon, 06 Jan 2025 02:06:21 +0000
Message-ID: <371304.rc1903456963@nixpkgs.nixlore.dev>
In-Reply-To: <371304.patch.db3a3f7c1ba4@nixpkgs.nixlore.dev>
References: <371304@nixpkgs.nixlore.dev> <371304.patch.db3a3f7c1ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371304#discussion_r1903456963
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
> @@ -30,6 +31,11 @@ stdenvNoCC.mkDerivation {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = nix-update-script {

use unstableGitUpdater, it's simpler and out of the box
