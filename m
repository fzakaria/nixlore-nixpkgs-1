From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.15.5 -> 3.15.9
Date: Wed, 11 Sep 2024 19:10:26 +0000
Message-ID: <341148.r2298373187@nixpkgs.nixlore.dev>
In-Reply-To: <341148@nixpkgs.nixlore.dev>
References: <341148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341148#pullrequestreview-2298373187
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ gamescope --version
[gamescope] [Info]  console: gamescope version 3.15.7 (gcc 13.3.0)
```

LGTM

Maybe we can also add a version check to `passthru.tests` to make sure our workaround works?

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
