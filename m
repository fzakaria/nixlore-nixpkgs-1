From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/lxc/container: allow useDhcp with LXC containers
Date: Sun, 24 Nov 2024 14:54:24 +0000
Message-ID: <358519.c2496044954@nixpkgs.nixlore.dev>
In-Reply-To: <358519@nixpkgs.nixlore.dev>
References: <358519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358519#issuecomment-2496044954
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the default behavior was to match both physical and virtual ethernet interfaces. I think we should keep it instead of only enabling for veth.
