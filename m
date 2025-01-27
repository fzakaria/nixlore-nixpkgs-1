From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: tag manpage references
Date: Mon, 27 Jan 2025 13:29:51 +0000
Message-ID: <377184.rc1930531587@nixpkgs.nixlore.dev>
In-Reply-To: <377184.patch.953f72e76ec2@nixpkgs.nixlore.dev>
References: <377184@nixpkgs.nixlore.dev> <377184.patch.953f72e76ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377184#discussion_r1930531587
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -194,7 +194,7 @@ in
>            DAEMON = mkOption {
>              default = { };
>              description = ''
> -              This section lists long running daemons to start before any SERVICES are spawned. master(8) will ensure that these processes are running, restarting any process which dies or forks. All listed processes will be shutdown when master(8) is exiting.
> +              This section lists long running daemons to start before any SERVICES are spawned. {manpage}`master(8)` will ensure that these processes are running, restarting any process which dies or forks. All listed processes will be shutdown when {manpage}`master(8)` is exiting.

https://linux.die.net/man/8/master

I didn't think this was real but it is
