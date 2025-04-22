From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [BACKPORT 24.11] openbao: init at 2.2.0
Date: Tue, 22 Apr 2025 13:56:51 +0000
Message-ID: <400764.rc2054180271@nixpkgs.nixlore.dev>
In-Reply-To: <400764.patch.a6e644beb87c@nixpkgs.nixlore.dev>
References: <400764@nixpkgs.nixlore.dev> <400764.patch.a6e644beb87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400764#discussion_r2054180271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  go_1_24,
> +  testers,
> +  openbao,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule.override { go = go_1_24; } rec {

buildGo124Module is the correct alias to use here
