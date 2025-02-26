From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Wed, 26 Feb 2025 21:35:17 +0000
Message-ID: <357879.rc1972451240@nixpkgs.nixlore.dev>
In-Reply-To: <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1972451240
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/redis-test-hook.section.md b/doc/hooks/redis-test-hook.section.md
> @@ -0,0 +1,60 @@
> [...]
> +
> +Exported variables:
> +
> +- `REDIS_SOCKET`: UNIX domain socket path
> +
> +Bash-only variables:
> +
> + - `redisTestPort`: Port to use by Redis. Defaults to `6379`

What is the rationale between these two types of variables?
