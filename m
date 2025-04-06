From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hours: init at 0.5.0
Date: Sun, 06 Apr 2025 14:17:03 +0000
Message-ID: <396527.rc2030165415@nixpkgs.nixlore.dev>
In-Reply-To: <396527.rc2030162950@nixpkgs.nixlore.dev>
References: <396527@nixpkgs.nixlore.dev> <396527.rc2030162950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396527#discussion_r2030165415
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hours/package.nix b/pkgs/by-name/ho/hours/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule rec {

Isn't this an anti-pattern? https://github.com/NixOS/nixpkgs/issues/310373
