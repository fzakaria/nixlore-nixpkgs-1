From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Thu, 27 Nov 2025 01:14:37 +0000
Message-ID: <398667.rc2566874776@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2566370156@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2566370156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2566874776
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,439 @@
> [...]
> +                public_url = mkOption {
> +                  type = types.nullOr types.str;
> +                  default = null;
> +                  description = "Public URL if different. This affects certain parts of the web UI.";
> +                  example = "https://headscale.example.com";
> +                };
> +
> +                config_path = mkOption {

I've added a PR #465448 to retrieve the file.
