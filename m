From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Fri, 25 Apr 2025 09:59:32 +0000
Message-ID: <401680.rc2059941930@nixpkgs.nixlore.dev>
In-Reply-To: <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2059941930
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix

There's nothing pkgs specific here. Should we move this into lib.cli ?
