From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-call: init at 0.5.16; lk-jwt-service: init at main
Date: Thu, 23 May 2024 14:41:27 +0000
Message-ID: <300966.rc1611827288@nixpkgs.nixlore.dev>
In-Reply-To: <300966.patch.f227d4794148@nixpkgs.nixlore.dev>
References: <300966@nixpkgs.nixlore.dev> <300966.patch.f227d4794148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300966#discussion_r1611827288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "lk-jwt-service";
> +  # No releases yet, so we use the latest commit
> +  version = "d64476283494c4f13a960c890a258fe5b1a0979f";

Please use the unstable format 0-unstable-2024-XX-XX
