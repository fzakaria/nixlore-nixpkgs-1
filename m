From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 16:20:45 +0000
Message-ID: <385143.rc2106245761@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106245761
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -45,7 +117,7 @@ in
>          example = "github:kloenk/nix";
>          description = ''
>            The Flake URI of the NixOS configuration to build.
> -          Disables the option {option}`system.autoUpgrade.channel`.
> +          Disables the option [{option}`system.autoUpgrade.channel`](#opt-system.autoUpgrade.channel).

It was correct before. `` {option}`foo` `` is how you link to an option, not with `#opt-foo`.
