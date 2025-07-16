From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: 3.0.3 -> 3.1.5
Date: Wed, 16 Jul 2025 08:48:39 +0000
Message-ID: <415594.c3077591854@nixpkgs.nixlore.dev>
In-Reply-To: <415594@nixpkgs.nixlore.dev>
References: <415594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415594#issuecomment-3077591854
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `beets` is a regression here, all others seem fine. Looks like one test is failing now and might need to be disabled.

Beets maintainers @aszlig @doronbehar @lovesegfault @montchr @pjones, can you have a look?

```
FAILED test/plugins/test_embedart.py::EmbedartCliTest::test_reject_different_art - AssertionError: Image written is not /build/source/test/rsrc/abbey.jpg
= 1 failed, 1857 passed, 47 skipped, 9 xfailed, 73 warnings in 136.29s (0:02:16) =
```
