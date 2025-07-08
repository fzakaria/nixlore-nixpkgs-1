From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix run0 failing to run commands
Date: Tue, 08 Jul 2025 14:28:37 +0000
Message-ID: <419588.c3049196004@nixpkgs.nixlore.dev>
In-Reply-To: <419588@nixpkgs.nixlore.dev>
References: <419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419588#issuecomment-3049196004
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Caveat: I guess it’s probably possible to escalate with `systemd-run` directly even when `run0` is not set up? In that case I think we could turn on the module by default if polkit is enabled, say. But I’d feel better about there being an opt‐out at least.)
