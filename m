From: "skylarmb" <skylarmb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dynamicBoost option breaks nixos-rebuild switch when new kernel comes out
Date: Thu, 14 Aug 2025 03:31:19 +0000
Message-ID: <364986.c3186661285@nixpkgs.nixlore.dev>
In-Reply-To: <364986@nixpkgs.nixlore.dev>
References: <364986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364986#issuecomment-3186661285
X-GitHub-Login: skylarmb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can also happen when using hybrid graphics (in my case `supergfxctl` on an Asus laptop, but probably similar with Optimus or any other similar tech). If you attempt a `nixos-rebuild` while running on the integrated GPU (the nvidia card is essentially disabled) this is going to happen. 

Hope this necropost helps a future googler like me
