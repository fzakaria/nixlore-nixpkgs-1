From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 26 Mar 2025 13:55:04 +0000
Message-ID: <388463.rc2014205679@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2014205679
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -288,6 +357,86 @@ in
> [...]
> +      mkOption {
> +        default = { };
> +        type = lib.types.attrsOf settingsType;
> +        description = ''
> +          Dovecot configuration, see <https://doc.dovecot.org/2.4.0/core/summaries/settings.html#all-dovecot-settings>
> +          for all available options. Note that when using this option,
> +          all other services.dovecot2 options will have no effect on
> +          the Dovecot configuration.

> Note that when using this option, all other services.dovecot2 options will have no effect on the Dovecot configuration.

I don't think that's right.
