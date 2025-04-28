From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Mon, 28 Apr 2025 09:36:11 +0000
Message-ID: <401680.rc2063295585@nixpkgs.nixlore.dev>
In-Reply-To: <401680.rc2059941930@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.rc2059941930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2063295585
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix

We can expose it as a passthru of the `systemd` derivation if that's what you're thinking about. Also works for me.
