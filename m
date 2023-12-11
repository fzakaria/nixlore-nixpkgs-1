From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking-interfaces: fix rootless ping
Date: Mon, 11 Dec 2023 18:51:29 +0000
Message-ID: <273510.r1775951126@nixpkgs.nixlore.dev>
In-Reply-To: <273510@nixpkgs.nixlore.dev>
References: <273510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273510#pullrequestreview-1775951126
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

> In that case the range is "0 1", which is effectively restricts ping to only root.

`man icmp` says:

> The default is "1 0", which means no group is allowed to create ICMP Echo sockets.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
