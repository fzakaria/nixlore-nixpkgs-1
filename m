From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clickhouse-driver: drop nose dependency
Date: Wed, 31 Jul 2024 19:00:43 +0000
Message-ID: <330959.c2261205791@nixpkgs.nixlore.dev>
In-Reply-To: <330959@nixpkgs.nixlore.dev>
References: <330959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330959#issuecomment-2261205791
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean? We have a `clickhouse` package that seems to be building successfully on the unstable channel these days. I assume at the time of the comment it wasn’t working.

Oh yeah, well added it, not much of a progression:

```
================== 30 passed, 1 skipped, 418 errors in 5.12s ===================
```
All errors seems due to

```
RuntimeError: Error during communication. b'Code: 210. DB::NetException: Connection refused (localhost:9000). (NETWORK_ERROR)\n\n'
```

What should I do?
