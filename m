From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-chrony-exporter: init at 0.12.0
Date: Thu, 27 Mar 2025 11:05:04 +0000
Message-ID: <393681.rc2016257827@nixpkgs.nixlore.dev>
In-Reply-To: <393681.patch.79d4553a8059@nixpkgs.nixlore.dev>
References: <393681@nixpkgs.nixlore.dev> <393681.patch.79d4553a8059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393681#discussion_r2016257827
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix b/pkgs/by-name/pr/prometheus-chrony-exporter/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +buildGoModule rec {

Use `finalAttrs`, see https://github.com/NixOS/nixpkgs/pull/390220
