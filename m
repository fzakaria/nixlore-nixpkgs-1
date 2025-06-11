From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xdg: `xdg.autostart.enable = false` has no effect
Date: Wed, 11 Jun 2025 16:07:21 +0000
Message-ID: <380166.c2963398736@nixpkgs.nixlore.dev>
In-Reply-To: <380166@nixpkgs.nixlore.dev>
References: <380166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380166#issuecomment-2963398736
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has recently started being a problem for me, where systemd services will fail because they are already running as an autostarted instance. What changed?
