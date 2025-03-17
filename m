From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: update 3.14.1 -> 3.17.0 and fix test
Date: Mon, 17 Mar 2025 12:30:46 +0000
Message-ID: <390097.r2690303092@nixpkgs.nixlore.dev>
In-Reply-To: <390097@nixpkgs.nixlore.dev>
References: <390097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390097#pullrequestreview-2690303092
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390097`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sonarlint-ls

Think we try to avoid bundling formatting changes with updates.
Suggestion:
```
  passthru = {
    updateScript = ...;
  };
```

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
