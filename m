From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sat, 20 Jan 2024 00:27:52 +0000
Message-ID: <282022.rc1460079914@nixpkgs.nixlore.dev>
In-Reply-To: <282022.r1834077999@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.r1834077999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1460079914
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -239,6 +239,8 @@ in
>        '';
>      };
>  
> +    boot.initrd.gptAutoRoot.enable = lib.mkEnableOption (lib.mdDoc "systemd-gpt-auto-generator for the root file system");

Missing "Use" to start with this sentence? And maybe:

> Use `systemd-gpt-auto-generator` to find the root file system. See the [Discoverable Partitions Spec](https://uapi-group.org/specifications/specs/discoverable_partitions_specification/) for more.
