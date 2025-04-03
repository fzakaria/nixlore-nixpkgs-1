From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 18:01:40 +0000
Message-ID: <385143.rc2027503111@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2027503111
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +253,251 @@ in
> [...]
> +
> +          If it is used, then the `nixos-upgrade-desyncs` command is added to the system
> +          environment, that can be used to try to upgrade the desyncs to the current channel
> +          version.
> +          If they build fine then they will be upgraded, if not they will be left at their
> +          current setting.
> +
> +          Using `maxDesyncAge`, you can limit the number of rebuilds that one nixpkgs

If `maxDesyncAge` is an option, could you link to it?
