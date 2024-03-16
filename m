From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: 4.8.4 -> 4.9.0
Date: Sat, 16 Mar 2024 17:29:39 +0000
Message-ID: <296229.rc1527205278@nixpkgs.nixlore.dev>
In-Reply-To: <296229.patch.0537bbd04297@nixpkgs.nixlore.dev>
References: <296229@nixpkgs.nixlore.dev> <296229.patch.0537bbd04297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296229#discussion_r1527205278
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -129,6 +129,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The `power.ups` module now generates `upsd.conf`, `upsd.users` and `upsmon.conf` automatically from a set of new configuration options. This breaks compatibility with existing `power.ups` setups where these files were created manually. Back up these files before upgrading NixOS.
>  
> +- `pdns` was updated to version [v4.9.0](https://doc.powerdns.com/authoritative/changelog/4.9.html#change-4.9.0), which introduces breaking changes. Check out the [Upgrade Notes](https://doc.powerdns.com/authoritative/upgrading.html#to-4-9-0) for details.

You might better future-proof this by saying `4.9.x`, because I'm sure we won't remember to revisit this if we make a further bump before release.
