From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-firewall-tool: broken with nf_tables
Date: Sat, 02 Nov 2024 14:46:21 +0000
Message-ID: <353129.c2453012743@nixpkgs.nixlore.dev>
In-Reply-To: <353129@nixpkgs.nixlore.dev>
References: <353129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353129#issuecomment-2453012743
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like https://github.com/NixOS/nixpkgs/commit/cabbab19e21814cb41a4d2aff474924e511aaa31 (https://github.com/NixOS/nixpkgs/pull/324615) solved it already ... can we backport it?
