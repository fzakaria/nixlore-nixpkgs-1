From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Wed, 04 Jun 2025 20:36:49 +0000
Message-ID: <413925.c2941389487@nixpkgs.nixlore.dev>
In-Reply-To: <413925@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#issuecomment-2941389487
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it something used in the CI config?

Nope. In fact it is still used in

https://github.com/NixOS/nixpkgs/blob/828045c92997e29eb9aa7c88df7cea2ce6ecca88/nixos/lib/testing/network.nix#L94-L110

which got overlooked by me. If you can help migrating it to `networking.hosts`, I'll be grateful, otherwise I will take a look tommorrow. Signing off for the night!
