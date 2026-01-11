From: "azzz23" <azzz23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: home-assistant container fails to probe zigbee usb coordinator
Date: Sun, 11 Jan 2026 13:43:44 +0000
Message-ID: <416817.c3734574097@nixpkgs.nixlore.dev>
In-Reply-To: <416817@nixpkgs.nixlore.dev>
References: <416817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416817#issuecomment-3734574097
X-GitHub-Login: azzz23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue. Disabling rootless docker with `nixos-rebuild switch`  and/or reloading docker with `systemctl` isn't enough. OS has to be restarted to take effect.
