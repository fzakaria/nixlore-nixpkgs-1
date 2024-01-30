From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Tue, 30 Jan 2024 09:38:16 +0000
Message-ID: <278984.rc1470870725@nixpkgs.nixlore.dev>
In-Reply-To: <278984@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1470870725
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1320,6 +1317,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
>    The configuration file could previously be read, when `userControlled.enable` (non-default),
>    by users who are in both `wheel` and `userControlled.group` (defaults to `wheel`)
>  
> +- The `drbd` out-of-tree Linux kernel driver has been added in version `9.2.7`. With it the DRBD 9.x features can be used instead of the 8.x features provided by the `8.4.11` in-tree driver.

please drop this change since 23.11 was already released.
