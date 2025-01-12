From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 12 Jan 2025 18:53:40 +0000
Message-ID: <337345.c2585878444@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2585878444
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a functioning sound server is useful even when you aren’t using a major desktop environment. You can set `services.pipewire.enable = false;` if you don’t want it, or `services.graphical-desktop.enable = false;` if you want to manage your desktop setup without the default integration.
