From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.05] discord: format, update discord-canary and discord-ptb, refactor meta
Date: Sun, 13 Oct 2024 17:16:13 +0000
Message-ID: <348303.rc1798465352@nixpkgs.nixlore.dev>
In-Reply-To: <348303.patch.b12847e71000@nixpkgs.nixlore.dev>
References: <348303@nixpkgs.nixlore.dev> <348303.patch.b12847e71000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348303#discussion_r1798465352
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -1,34 +1,92 @@
> [...]
> +  systemd,
> +  libappindicator-gtk3,
> +  libdbusmenu,
> +  writeScript,
> +  python3,
> +  runCommand,
> +  libunity,
> +  speechd-minimal,

Eval fail from this
