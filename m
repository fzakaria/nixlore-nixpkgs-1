From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2raya: fix nftables support
Date: Wed, 03 Apr 2024 03:13:53 +0000
Message-ID: <301084.r1975401668@nixpkgs.nixlore.dev>
In-Reply-To: <301084@nixpkgs.nixlore.dev>
References: <301084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301084#pullrequestreview-1975401668
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic of using iptables and nftables in this module is a bit confusing. Some parts are a choice between the two, but in other parts `nftables` is optionally added. Could you tidy it at the same time?
