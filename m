From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Wed, 16 Jul 2025 19:40:37 +0000
Message-ID: <420888.c3080037744@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3080037744
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see this in Nixpkgs, and I don't think there's anything we need to wait for. With m1n1 in Nixpkgs, I could use my own kernel override and easily use NixOS on Apple Silicon without needing any extra third-party Nix code.  I don't see any real reason _not_ to merge this basically as is.  nixos-apple-silicon can continue using its own m1n1 package if it wants to.
