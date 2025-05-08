From: "netpleb" <netpleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nixos container with private networking no longer start
Date: Thu, 08 May 2025 21:12:39 +0000
Message-ID: <389104.c2864323319@nixpkgs.nixlore.dev>
In-Reply-To: <389104@nixpkgs.nixlore.dev>
References: <389104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389104#issuecomment-2864323319
X-GitHub-Login: netpleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if your use case permits, and so long as you are using `systemd-networkd` in the container, then another workaround is to set `      systemd.network.wait-online.enable = false;` in the container.
