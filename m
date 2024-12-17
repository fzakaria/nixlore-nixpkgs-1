From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Tue, 17 Dec 2024 14:29:27 +0000
Message-ID: <351678.c2548613253@nixpkgs.nixlore.dev>
In-Reply-To: <351678@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#issuecomment-2548613253
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Force-pushed](https://github.com/NixOS/nixpkgs/compare/8a29f4d08b59cfa728d03cc8da540dd9863ddee6..163f5b6a762a472fe4e9963f28b86a60e359f44e) with a single change: in the case where the nftables-based NixOS firewall is used, `temporarilyOpenFirewall` will use the existing `temp-ports` set instead of an additional rule for packets bound for agnos. Hopefully this is a better solution, although `temp-ports` seems to mostly be intended for use by `nixos-firewall-tool`.
