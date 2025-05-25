From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 17:31:58 +0000
Message-ID: <385143.rc2106261912@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2106245761@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2106245761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106261912
X-GitHub-Login: Ekleog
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

This is not true. You can check that [it does not currently auto-link](https://search.nixos.org/options?channel=unstable&show=system.autoUpgrade.flake&from=0&size=50&sort=relevance&type=packages&query=system.autoupgrade.flake) while [another option like what I changed it to does auto-link](https://search.nixos.org/options?channel=unstable&show=services.akkoma.extraStatic&from=0&size=50&sort=relevance&type=packages&query=extraStatic).
