From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2raya: fix nftables support
Date: Wed, 03 Apr 2024 08:11:00 +0000
Message-ID: <301084.c2033858102@nixpkgs.nixlore.dev>
In-Reply-To: <301084@nixpkgs.nixlore.dev>
References: <301084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301084#issuecomment-2033858102
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The logic of using iptables and nftables in this module is a bit confusing. Some parts are a choice between the two, but in other parts `nftables` is optionally added. Could you tidy it at the same time?

It seems that v2raya cannot run without iptables as a dependency even when using nftables
