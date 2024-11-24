From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/lxc/container: allow useDhcp with LXC containers
Date: Sun, 24 Nov 2024 11:27:22 +0000
Message-ID: <358519.c2495950826@nixpkgs.nixlore.dev>
In-Reply-To: <358519@nixpkgs.nixlore.dev>
References: <358519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358519#issuecomment-2495950826
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to add a separate `99-veth-default-dhcp` that matches veth interfaces instead?
