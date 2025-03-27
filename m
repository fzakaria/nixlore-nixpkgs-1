From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: 10.3 -> 10.4
Date: Thu, 27 Mar 2025 17:25:15 +0000
Message-ID: <393403.r2722798157@nixpkgs.nixlore.dev>
In-Reply-To: <393403@nixpkgs.nixlore.dev>
References: <393403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393403#pullrequestreview-2722798157
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh yabridge doesn't currently support 10.x, so it'd be ok to ignore it for now.

> Wine 9.22 and Wine 10.x currently don't work with yabridge. You will have to [downgrade to Wine 9.21](https://github.com/robbert-vdh/yabridge#downgrading-wine) for the time being.

I was considering adding a custom variant for yabridge, but I haven't gotten around to that yet. I was struggling to set something up just with `overrideAttrs`, so maybe just another source in here would be simpler?

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
