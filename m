From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix openvpn; refactor install and fixup
Date: Wed, 02 Apr 2025 20:02:10 +0000
Message-ID: <394130.r2737431752@nixpkgs.nixlore.dev>
In-Reply-To: <394130@nixpkgs.nixlore.dev>
References: <394130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394130#pullrequestreview-2737431752
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I guess this is as good as we're going to get here. Ideally the sudo requirement should go away and it should just use netlink for this, but oof.

Reviewed-by: K900 <K900@users.noreply.github.com>
