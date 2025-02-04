From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Tue, 04 Feb 2025 07:30:14 +0000
Message-ID: <357879.rc1940635605@nixpkgs.nixlore.dev>
In-Reply-To: <357879.rc1929038332@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev> <357879.rc1929038332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#discussion_r1940635605
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/memcached-test-hook.section.md b/doc/hooks/memcached-test-hook.section.md
> @@ -0,0 +1,50 @@
> [...]
> +
> +  # ...
> +
> +  nativeCheckInputs = [
> +    memcachedTestHook
> +  ];
> +}
> +```

Fixed, as well as the redis hook docs
