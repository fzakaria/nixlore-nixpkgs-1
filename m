From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmc-tools: init at 3.0.4
Date: Sat, 31 May 2025 07:54:46 +0000
Message-ID: <412421.rc2117506604@nixpkgs.nixlore.dev>
In-Reply-To: <412421.patch.50de51ffa70d@nixpkgs.nixlore.dev>
References: <412421@nixpkgs.nixlore.dev> <412421.patch.50de51ffa70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412421#discussion_r2117506604
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmc-tools/package.nix b/pkgs/by-name/bm/bmc-tools/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "bmc-tools";
> +  version = "3.0.4";

Thanks for your help, why the unstable tag in version ?
