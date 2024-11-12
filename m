From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Tue, 12 Nov 2024 22:03:28 +0000
Message-ID: <355416.c2471675594@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2471675594
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea is to reuse `systemd-xdg-autostart-condition` which is a predictable mechanism from systemd's implementation of XDG Autostart. I would avoid custom solutions like probing for compositor-specific files or content of `XDG_SESSION_DESKTOP`.
