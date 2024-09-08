From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langgraph-{sdk,checkpoint,checkpoint-postgres,checkpoint-sqlite} Sept. 6 2024 update
Date: Sun, 08 Sep 2024 17:41:06 +0000
Message-ID: <340224.rc1749306639@nixpkgs.nixlore.dev>
In-Reply-To: <340224.rc1749286985@nixpkgs.nixlore.dev>
References: <340224@nixpkgs.nixlore.dev> <340224.rc1749286985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340224#discussion_r1749306639
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
> @@ -5,18 +5,20 @@
> [...]
>    langgraph-sdk,
>    poetry-core,
>    pythonOlder,
>    postgresql,
>    postgresqlTestHook,
>    pytestCheckHook,
>    pytest-asyncio,
> +  stdenv,

Nice. That's going in my bag of tricks.
