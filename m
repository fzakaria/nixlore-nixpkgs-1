From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend/resume loop on GNOME with `hardware.nvidia.powerManagement` enabled
Date: Thu, 08 Jan 2026 14:44:03 +0000
Message-ID: <336723.c3724194485@nixpkgs.nixlore.dev>
In-Reply-To: <336723@nixpkgs.nixlore.dev>
References: <336723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336723#issuecomment-3724194485
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this patch works: https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/462

Simplified version for gnome 49: https://github.com/7mind/nix-config/blob/main/patches/gnome-settings-daemon-suspend-loop-fix.patch
