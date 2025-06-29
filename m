From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Sun, 29 Jun 2025 08:57:30 +0000
Message-ID: <420930.c3016434287@nixpkgs.nixlore.dev>
In-Reply-To: <420930@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#issuecomment-3016434287
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420930`
Commit: `de79c8b50cacc4931bdfd76ed9c021d613d9a6c4`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- sdrpp

Both 1.1.0 and 1.2.1 failed to run on macOS with:
`[ERROR] Glfw Error 65548: Cocoa: Regular windows do not have icons on macOS`
