From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: increase priority of networking.nameservers
Date: Sun, 02 Mar 2025 11:16:21 +0000
Message-ID: <377577.c2692681903@nixpkgs.nixlore.dev>
In-Reply-To: <377577@nixpkgs.nixlore.dev>
References: <377577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377577#issuecomment-2692681903
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on what degree of "sane transitive configuration" we want the NixOS modules to have. I'm in favor of keeping it, so that all components fiddling around with `resolv.conf` can do the appropriate actions to use the name servers specified in `networking.nameserver`.

If we remove it, I see many users wondering why dnscrypt2-proxy is not used.
