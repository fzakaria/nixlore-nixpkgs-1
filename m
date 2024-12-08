From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add `Dns` option to allow users to use `DoT`.
Date: Sun, 08 Dec 2024 16:51:15 +0000
Message-ID: <362613.c2526216209@nixpkgs.nixlore.dev>
In-Reply-To: <362613@nixpkgs.nixlore.dev>
References: <362613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362613#issuecomment-2526216209
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't see any difference: 
https://github.com/NixOS/nixpkgs/blob/22c3f2cf41a0e70184334a958e6b124fb0ce3e01/nixos/modules/tasks/network-interfaces.nix#L589
https://github.com/NixOS/nixpkgs/blob/732d21150dfa9bce50a6eea5546c33c61bebb10d/nixos/modules/system/boot/resolved.nix#L13

Have you tried just setting `networking.nameservers = [ "9.9.9.9#dns.quad9.net" ];`?
