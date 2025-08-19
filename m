From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Tue, 19 Aug 2025 14:01:33 +0000
Message-ID: <416165.rc2285377488@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2285377488
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,605 @@
> [...]
> +          Settings here will be merged with the rest of the configuration (with
> +          the secret settings taking precedence in case of conflicts).
> +          Recommended settings:
> +          - misc.api_key, misc.nzb_key, misc.username, misc.password
> +          - misc.email_account, misc.email_pwd if email alerts are enabled
> +          - servers.<name>.username, servers.<name>.password
> +        '';
> +        default = null;

Could we make it a list of files instead?
