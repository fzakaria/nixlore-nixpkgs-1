From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 1.0.2 -> 1.0.3
Date: Sun, 25 May 2025 13:58:42 +0000
Message-ID: <410784.c2907843000@nixpkgs.nixlore.dev>
In-Reply-To: <410784@nixpkgs.nixlore.dev>
References: <410784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410784#issuecomment-2907843000
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works well

```
╭──────────────────────────────────────────────────────╮
│ ✻ Welcome to Claude Code!                            │
│                                                      │
│   /help for help, /status for your current setup     │
│                                                      │
│   cwd: /home/dz/github.com/ergoplatform/bounded-vec  │
╰──────────────────────────────────────────────────────╯


 ※ Tip: Use /memory to view and manage Claude memory

> what version of sonnet you are on

● Claude Sonnet 4 (claude-sonnet-4-20250514)

╭────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ >                                                                                                                                                                                          │
╰────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
  ? for shortcuts



Total cost:            $0.0544
Total duration (API):  24.3s
Total duration (wall): 27.8s
Total code changes:    0 lines added, 0 lines removed
Token usage by model:
    claude-3-5-haiku:  3.5k input, 90 output, 0 cache read, 0 cache write
       claude-sonnet:  4 input, 22 output, 0 cache read, 13.6k cache write
bash-5.1$ ^C
bash-5.1$ uname -a
Linux pop-os 6.8.0-76060800daily20240311-generic #202403110203~1714077665~22.04~4c8e9a0 SMP PREEMPT_DYNAMIC Thu A x86_64 x86_64 x86_64 GNU/Linux
bash-5.1$ export NIXPKGS_ALLOW_UNFREE=1 && nix run github:omarjatoi/nixpkgs/claude-code-v1.0.3#claude-code --impure -- --version
1.0.3 (Claude Code)
bash-5.1$ 

```
