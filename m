From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] valkey: 8.0.2 -> 8.0.3
Date: Sun, 27 Apr 2025 08:34:46 +0000
Message-ID: <402067.c2833325182@nixpkgs.nixlore.dev>
In-Reply-To: <402067@nixpkgs.nixlore.dev>
References: <402067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402067#issuecomment-2833325182
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails the checkPhase on linux. The error starts like this:

```
[exception]: Executing test client: assertion:cluster config did not reach a consistent state.
assertion:cluster config did not reach a consistent state
    while executing
[... long stack trace ...]
```
