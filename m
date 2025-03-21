From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 10.0.1 -> 10.0.2
Date: Fri, 21 Mar 2025 15:09:12 +0000
Message-ID: <391862.c2743666796@nixpkgs.nixlore.dev>
In-Reply-To: <391862@nixpkgs.nixlore.dev>
References: <391862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391862#issuecomment-2743666796
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391862 --package forgejo --package forgejo.passthru.tests`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- forgejo.passthru.tests.mysql
- forgejo.passthru.tests.sqlite3

  :white_check_mark: 3 packages built:

- forgejo
- forgejo.data (forgejo.data.data)
- forgejo.passthru.tests.postgres

ssh is segfaulting in forgejo.passthru.tests.mysql ( :grimacing: )
```
Test "Testing runner registration and action workflow" failed with error: "unit "gitea-runner-test.service" is inactive and there are no pending jobs"
```
in forgejo.passthru.tests.sqlite3
