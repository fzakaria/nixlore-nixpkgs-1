From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Tue, 01 Jul 2025 23:12:52 +0000
Message-ID: <420043.rc2178707659@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2178707659
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -7,6 +7,77 @@
> [...]
> +          "out"
> +        ];
> +        default = "out";
> +        description = ''
> +          The option is dictated by the plugin.  In or out are the only choices.
> +          You cannot make a plugin operate in a way it wasn't  designed just by
> +          changing this option. This option is to give a clue to the event dispatcher
> +          about which direction events flow. NOTE: inbound events are not supported yet.

```md
::: {.note}
Inbound events are not supported yet.
:::
