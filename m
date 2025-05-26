From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 26 May 2025 11:18:06 +0000
Message-ID: <410533.rc2107109538@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2107034126@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2107034126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2107109538
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
> @@ -0,0 +1,93 @@
> [...]
> +It can happen that the database doesn't get initialized for some reason.
> +To fix this you manually have to run the following commands once.
> +
> +Seed the database:
> +
> +```bash
> +librenms-artisan db:seed --force --no-interaction
> +```

I will adjust it accordingly 👍
