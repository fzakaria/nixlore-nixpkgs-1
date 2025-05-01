From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 13:37:33 +0000
Message-ID: <374302.r2809775823@nixpkgs.nixlore.dev>
In-Reply-To: <374302@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#pullrequestreview-2809775823
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like what you did with the enable flags, but one of them is just broken for now. Why include it? And some other nits.

## `nixpkgs-review` result for [#374302](https://github.com/NixOS/nixpkgs/pull/374302)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 374302`

Logs: https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/14776131383

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- astal.tray
- vala-panel-appmenu

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- astal.tray
- vala-panel-appmenu
