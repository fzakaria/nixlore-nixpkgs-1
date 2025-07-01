From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Tue, 01 Jul 2025 23:11:13 +0000
Message-ID: <420043.rc2178706304@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2178706304
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,82 @@
> [...]
> +              centage.
> +            '';
> +          };
> +        };
> +      };
> +
> +      default = { };
> +      description = "auditd configuration file contents. See `man 5 auditd.conf` for supported values.";

Use `{manpage}` here.
