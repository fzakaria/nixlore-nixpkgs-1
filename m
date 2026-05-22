From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-doc-gen: init at 0.5.0
Date: Fri, 22 May 2026 09:48:34 +0000
Message-ID: <414240.rc3287500484@nixpkgs.nixlore.dev>
In-Reply-To: <414240.patch.ffa15070cd4f@nixpkgs.nixlore.dev>
References: <414240@nixpkgs.nixlore.dev> <414240.patch.ffa15070cd4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414240#discussion_r3287500484
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chart-doc-gen/package.nix b/pkgs/by-name/ch/chart-doc-gen/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +buildGoModule rec {

Use finalAttrs instead of rec
