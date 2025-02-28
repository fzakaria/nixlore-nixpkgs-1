From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdall-proxy: init at 0.15.5
Date: Fri, 28 Feb 2025 08:20:54 +0000
Message-ID: <385501.rc1974997415@nixpkgs.nixlore.dev>
In-Reply-To: <385501.patch.76bebdf18ffd@nixpkgs.nixlore.dev>
References: <385501@nixpkgs.nixlore.dev> <385501.patch.76bebdf18ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385501#discussion_r1974997415
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoModule,
> +  lib,
> +}:
> +let
> +  pname = "heimdall-proxy";
> +  version = "0.15.5";
> +  commit = "44470ca68c42e1f56d7f3a913062c2d9963b879e";

What's the use of this attribute?
