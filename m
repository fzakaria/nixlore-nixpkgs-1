From: "azzz23" <azzz23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: home-assistant container fails to probe zigbee usb coordinator
Date: Mon, 23 Jun 2025 16:54:07 +0000
Message-ID: <416817.c2997198078@nixpkgs.nixlore.dev>
In-Reply-To: <416817@nixpkgs.nixlore.dev>
References: <416817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416817#issuecomment-2997198078
X-GitHub-Login: azzz23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be an issue with permissions . When I run `minicom -D /dev/ttyUSB0 -b 115200` on host, device opens. When I run the same command inside home assistant container I get `minicom: cannot open /dev/ttyUSB0: Permission denied`.
Even when running `docker` with `--privileged` flag.
