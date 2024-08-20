From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: remove deprecated option "extraConfig"
Date: Tue, 20 Aug 2024 20:51:07 +0000
Message-ID: <335957.r2249072953@nixpkgs.nixlore.dev>
In-Reply-To: <335957@nixpkgs.nixlore.dev>
References: <335957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335957#pullrequestreview-2249072953
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense to me, I had a quick look at discourse in case anyone had popped up saying some odd configuration can't be represented, wrt deprecation. Also I can't think of any, given it's just command line flags, and we have a way of repeating command line flags (i.e. lists).

I can't merge, and honestly I'm sadly not very active in the NixOS community/development to give good code review, but LGTM.

Reviewed-by: KoviRobi <KoviRobi@users.noreply.github.com>
