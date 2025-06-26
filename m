From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] garage_2: init at 2.0.0, move tests to runTest
Date: Thu, 26 Jun 2025 21:29:33 +0000
Message-ID: <419267.c3010186660@nixpkgs.nixlore.dev>
In-Reply-To: <419267@nixpkgs.nixlore.dev>
References: <419267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419267#issuecomment-3010186660
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419267 --package nixosTests.garage_2 --package garage_1 --package nixosTests.garage_1 --package garage_2`
Commit: `f1671cc197d330b8e946a7f072ea7871dad5aacf`

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.garage_1.basic
- nixosTests.garage_1.with-3node-replication
- nixosTests.garage_2.basic
- nixosTests.garage_2.with-3node-replication

  :white_check_mark: 2 packages built:

- garage_1
- garage_2
