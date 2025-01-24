From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Fri, 24 Jan 2025 17:46:26 +0000
Message-ID: <357879.rc1929039682@nixpkgs.nixlore.dev>
In-Reply-To: <357879.patch.74c386d399b8@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.patch.74c386d399b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1929039682
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/memcached-test-hook.section.md b/doc/hooks/memcached-test-hook.section.md
> @@ -0,0 +1,50 @@
> [...]
> +  ''
> +```
> +
> +## Variables {#sec-memcachedTestHook-variables}
> +
> +Bash-only variables:
> +
> + - `memcachedTestPort`: Port to use by Memcached. Defaults to `11211`

Please also expose the unix domain socket.
