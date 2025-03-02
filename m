From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: increase priority of networking.nameservers
Date: Sun, 02 Mar 2025 02:37:07 +0000
Message-ID: <377577.c2692523522@nixpkgs.nixlore.dev>
In-Reply-To: <377577@nixpkgs.nixlore.dev>
References: <377577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377577#issuecomment-2692523522
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be better to remove the config for `networking.nameservers` from dnscrypt-proxy2 module? The users will need to manage the resolv.conf file themselves, either with systemd-resolved, openresolv or manually set nameservers.
