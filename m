From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 29 Jun 2025 14:05:29 +0000
Message-ID: <416148.rc2173772126@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172119617@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172119617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173772126
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        description = ''
> +          Additional attributes to be merged with the configuration options and written to Pangolin's config.yml file.
> +        '';
> +        example = {
> +          app = {
> +            save_logs = true;
> +          };
> +          domains.domain1 = {

well, shoot. nevermind then.
