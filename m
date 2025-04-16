From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: init at 0.10.3-etke39
Date: Wed, 16 Apr 2025 09:46:15 +0000
Message-ID: <397055.rc2046546519@nixpkgs.nixlore.dev>
In-Reply-To: <397055.rc2042632181@nixpkgs.nixlore.dev>
References: <397055@nixpkgs.nixlore.dev> <397055.rc2042632181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397055#discussion_r2046546519
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synapse-admin-etkecc/package.nix b/pkgs/by-name/sy/synapse-admin-etkecc/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  nodejs,
> +  nix-update-script,
> +  writers,
> +}:

Thanks!
