From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: 4.2.3 -> 4.3.0
Date: Fri, 04 Dec 2026 13:07:52 +0000
Message-ID: <597494.c7412415380@nixpkgs.nixlore.dev>
In-Reply-To: <597494@nixpkgs.nixlore.dev>
References: <597494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597494#issuecomment-7412415380
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130752.KkNFimVL78hiipQay18v1-hOS-vQDHsWf9k19UtiUWI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `bb85d2efe2ddca12f886ec3a7d8841f3a1a5477d`

---
### `x86_64-linux`

  ✅ 1 package built:

- kore

Smoke test: created an app with `kodev create`, built it with `kodev build` and ran it with `kore -n -r`. `GET /` returned 200 (`server: kore (4.3.0)`), an unknown route returned 404, and a POST with an oversized `Content-Length` was rejected with 413 while the server kept serving.

Assisted by Claude Code (Claude Opus 5.5).
