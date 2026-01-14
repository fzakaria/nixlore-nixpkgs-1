From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 14 Jan 2026 09:48:50 +0000
Message-ID: <398667.rc2689725666@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2441481478@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2441481478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2689725666
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane-agent/package.nix b/pkgs/by-name/he/headplane-agent/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "hp_agent";

Done
