From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud: drop 27, 28.0.6 -> 28.0.7, 29.0.2 -> 29.0.3
Date: Tue, 25 Jun 2024 12:12:20 +0000
Message-ID: <322397.rc1652692632@nixpkgs.nixlore.dev>
In-Reply-To: <322397.patch.60657a459180@nixpkgs.nixlore.dev>
References: <322397@nixpkgs.nixlore.dev> <322397.patch.60657a459180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322397#discussion_r1652692632
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -56,6 +56,8 @@
>    nvimpager settings: user commands in `-c` and `--cmd` now override the
>    respective default settings because they are executed later.
>  
> +- `pkgs.nextcloud27` has been removed since it's EOL.

fwiw will be expanded when nextcloud30 is out with the upgrade notes as usual.
