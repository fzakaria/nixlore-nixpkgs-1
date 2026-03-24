From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Tue, 24 Mar 2026 04:08:33 +0000
Message-ID: <307462.c4115261024@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-4115261024
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.resolved.enable = false;` fixes the issue for me, but this is not a good permanent solution.
Enabling resolved breaks it, even if `networking.networkmanager.dns = "systemd-resolved"` is set.
