From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:44:39 +0000
Message-ID: <385145.rc1986340801@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986340801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
> @@ -0,0 +1,110 @@
> [...]
> +to [`services.opencloud.environment`][mod-envFile], if TLS certificates are
> +generated and managed externally (e.g. if you are using OpenCloud behind reverse
> +proxy).
> +
> +If you want to manage the config file in your nix configuration, then it is
> +encouraged to use a secrets manager like sops-nix or agenix.
> +
> +Be careful not to write files containing secrets to the globally readable nix

This lacks details. What shouldn't I write to the nix store. What are the options to avoid that.
