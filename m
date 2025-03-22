From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Sat, 22 Mar 2025 15:51:16 +0000
Message-ID: <388807.rc2008802218@nixpkgs.nixlore.dev>
In-Reply-To: <388807.patch.88dfade94b88@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev> <388807.patch.88dfade94b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#discussion_r2008802218
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -11,6 +11,8 @@
>  - `squid` has been updated to version 7, this release includes multiple breaking changes, like ESI removal.
>    For more information, [check the release notes](https://github.com/squid-cache/squid/releases/tag/SQUID_7_0_1).
>  
> +- `postgresql` and `libpq` don't provide `pg_config` by default anymore. Instead, `pg_config` is available via `postgresql.pg_config` or `libpq.pg_config`. This allowed implementing it as a shell script, which can be build for both the build and host systems when cross-compiling. If your build fails to find `pg_config`, add `postgresql.pg_config` or `libpq.pg_config` to `nativeBuildInputs`.

`can be built`.
