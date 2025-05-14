From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add release about for AmneziaWG support
Date: Wed, 14 May 2025 13:09:59 +0000
Message-ID: <406378.rc2088907169@nixpkgs.nixlore.dev>
In-Reply-To: <406378.patch.5a316930c8c1@nixpkgs.nixlore.dev>
References: <406378@nixpkgs.nixlore.dev> <406378.patch.5a316930c8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406378#discussion_r2088907169
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -297,6 +300,8 @@
>      After you run ALTER EXTENSION, you must run [this SQL script](https://github.com/timescale/timescaledb-extras/blob/master/utils/2.15.X-fix_hypertable_foreign_keys.sql). For more details, see the following pull requests [#6797](https://github.com/timescale/timescaledb/pull/6797).
>      PostgreSQL 13 is no longer supported in TimescaleDB v2.16.
>  
> +- `networking.wireguard.enable = true` does not always add `wireguard-tools` to system packages anymore. Only when wireguard interfaces are configured, the backing implementation packages are added to system PATH.

This doesn't make sense. Why is it not fixed?
