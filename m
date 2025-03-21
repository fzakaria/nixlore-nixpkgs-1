From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 10.0.1 -> 10.0.2
Date: Fri, 21 Mar 2025 13:35:05 +0000
Message-ID: <391862.c2743385845@nixpkgs.nixlore.dev>
In-Reply-To: <391862@nixpkgs.nixlore.dev>
References: <391862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391862#issuecomment-2743385845
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391862 --package forgejo`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- forgejo
- forgejo.data (forgejo.data.data)

Fails with:
```
2025/03/21 13:29:48 ...migrations/common.go:18:WarnAndNotice() [W] PR #3 in <GitlabDownloader http://127.0.0.1:34841 [6590996]/archbuild> has invalid HeadRef: cgtx:review
--- FAIL: TestURLAllowedSSH (0.01s)
    --- FAIL: TestURLAllowedSSH/Pushmirror_URL (0.00s)
        migrate_test.go:128: 
                Error Trace:    /build/source/services/migrations/migrate_test.go:128
                Error:          Received unexpected error:
                                migration/cloning from 'git.gay' is not allowed.
                Test:           TestURLAllowedSSH/Pushmirror_URL
```
