From: "bakito" <bakito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubexporter: init at 0.6.3; maintainers: add bakito
Date: Sat, 01 Mar 2025 09:24:38 +0000
Message-ID: <384179.rc1976372799@nixpkgs.nixlore.dev>
In-Reply-To: <384179.rc1976371303@nixpkgs.nixlore.dev>
References: <384179@nixpkgs.nixlore.dev> <384179.rc1976371303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384179#discussion_r1976372799
X-GitHub-Login: bakito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubexporter/package.nix b/pkgs/by-name/ku/kubexporter/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule rec {
> +  pname = "kubexporter";
> +  version = "0.6.2";
> +  cli = "kubexporter";

@GaetanLepage  I took kuttl as a reference 😳

I can remove it if it is not needed.
