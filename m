From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 06:54:41 +0000
Message-ID: <305538.rc1597565922@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597565922
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +      '';
> +    };
> +    tmpDBDir = mkOption {
> +      type = path;
> +      default = "/run/cyrus/db";
> +      description = ''
> +        Locations for DB files.
> +        DBs under this directory are recreated upon initialization, so should live in ephemeral storage for best performance.

```suggestion
        Location for database files. Databases in this directory are recreated upon startup, so ideally they should live in ephemeral storage for best performance.
```
