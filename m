From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Wed, 31 Jul 2024 07:31:39 +0000
Message-ID: <305538.rc1698038031@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1698038031
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,370 @@
> [...]
> +                cmd = [
> +                  "ctl_cyrusdb"
> +                  "-r"
> +                ];
> +              };
> +            };
> +            description = ''
> +              This section lists the processes to run before any SERVICES are spawned. This section is typically used to initialize databases. Master itself will not startup until all tasks in START have completed, so put no blocking commands here.

Consider splitting this into multiple lines
