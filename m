From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend/resume loop on GNOME with `hardware.nvidia.powerManagement` enabled
Date: Thu, 08 Jan 2026 14:06:32 +0000
Message-ID: <336723.c3724034685@nixpkgs.nixlore.dev>
In-Reply-To: <336723@nixpkgs.nixlore.dev>
References: <336723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336723#issuecomment-3724034685
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: https://github.com/7mind/nix-config/blob/ef8bb9e07d868bb8fc95b196a10016aea6ed9cc9/modules/nixos/power-suspend-quirks.nix#L60
