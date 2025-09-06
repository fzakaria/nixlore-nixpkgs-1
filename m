From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: source /etc/profile to account for changed PATH
Date: Sat, 06 Sep 2025 21:51:04 +0000
Message-ID: <365403.r3193922441@nixpkgs.nixlore.dev>
In-Reply-To: <365403@nixpkgs.nixlore.dev>
References: <365403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365403#pullrequestreview-3193922441
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed, this fixes `nixos-install` via chroot (when it fails with `/nix/var/nix/profiles/system/sw/bin/bash: line 10: mount: command not found`).

Reviewed-by: CyberShadow <CyberShadow@users.noreply.github.com>
