From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Fri, 24 Jan 2025 17:45:35 +0000
Message-ID: <357879.rc1929038846@nixpkgs.nixlore.dev>
In-Reply-To: <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.patch.aa01fb4e175b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1929038846
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/redis-test-hook.section.md b/doc/hooks/redis-test-hook.section.md
> @@ -0,0 +1,50 @@
> [...]
> +  ''
> +```
> +
> +## Variables {#sec-redisTestHook-variables}
> +
> +Bash-only variables:
> +
> + - `redisTestPort`: Port to use by Redis. Defaults to `6379`

Can we also expose redis over a unix domain socket?
