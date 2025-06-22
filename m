From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-sessionx: 0-unstable-2024-09-22 -> 0-unstable-2025-01-07
Date: Sun, 22 Jun 2025 22:43:26 +0000
Message-ID: <415643.c2994498251@nixpkgs.nixlore.dev>
In-Reply-To: <415643@nixpkgs.nixlore.dev>
References: <415643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415643#issuecomment-2994498251
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the reference to `reload_sessions.sh` is gone from `sessionx.sh`, but i now see it referenced in `sessionx.tmux`. I haven't read that much in detail but perhaps the `SCRIPTS_DIR` in `sessionx.tmux` should be patched?
