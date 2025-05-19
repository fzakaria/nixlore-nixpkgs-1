From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: fix unixd config v2 support
Date: Mon, 19 May 2025 15:38:49 +0000
Message-ID: <391085.rc2096017107@nixpkgs.nixlore.dev>
In-Reply-To: <391085.patch.0923c8012183@nixpkgs.nixlore.dev>
References: <391085@nixpkgs.nixlore.dev> <391085.patch.0923c8012183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391085#discussion_r2096017107
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -383,8 +378,9 @@ in
>        };
>        description = ''
>          Configure Kanidm unix daemon.
> -        See [the documentation](https://kanidm.github.io/kanidm/stable/integrations/pam_and_nsswitch.html#the-unix-daemon)
> -        and [example configuration](https://github.com/kanidm/kanidm/blob/master/examples/unixd)
> +        See [the documentation](https://kanidm.github.io/kanidm/stable/integrations/pam_and_nsswitch.html#the-unix-daemon),
> +        [example configuration](https://github.com/kanidm/kanidm/blob/master/examples/unixd)
> +        and the [source](https://github.com/kanidm/kanidm/blob/master/unix_integration/resolver/src/unix_config.rs)

This link is dead. They moved the files around.
