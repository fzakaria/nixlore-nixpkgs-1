From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 13:40:23 +0000
Message-ID: <283768.rc1467667338@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1467364694@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1467364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1467667338
X-GitHub-Login: wexder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix

Is it required for caddy to run on 80/443 ? Let's say I would rather run it on different ports, then I shouldn't need the `CAP_NET_BIND_SERVICE` correct ?
80/443 is good default but we allowing users to change seems like a good option. But maybe it's too much options
