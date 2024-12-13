From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Fri, 13 Dec 2024 09:53:11 +0000
Message-ID: <347275.c2541025575@nixpkgs.nixlore.dev>
In-Reply-To: <347275@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#issuecomment-2541025575
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to give both, an implementation of this feature for nixos-rebuild-ng, and a nix-bundle interface a go - but I'd like to with that wait until https://github.com/NixOS/nixpkgs/pull/359345 and/or this PR are merged to avoid too many PRs & rebases in parallel in case we decide to change anything here.

So if anyone was planning on giving this a review or even test resulting images on the platforms you use, it would be great to do so soon ;)
