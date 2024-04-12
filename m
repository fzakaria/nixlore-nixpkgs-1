From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Fri, 12 Apr 2024 06:52:24 +0000
Message-ID: <296691.rc1562097322@nixpkgs.nixlore.dev>
In-Reply-To: <296691.rc1545806787@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev> <296691.rc1545806787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#discussion_r1562097322
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -394,6 +394,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> 
>    `redirectCode`.
> 
> +- `restic` module now has an option for inhibiting system sleep while backups are running, defaulting to off (not inhibiting sleep), available as [`services.restic.backups.<name>.inhibitsSleep`](#opt-services.restic.backups._name_.inhibitsSleep).

What do you think about the updated option description?
