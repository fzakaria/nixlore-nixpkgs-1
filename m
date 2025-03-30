From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sun, 30 Mar 2025 14:25:40 +0000
Message-ID: <394610.c2764587323@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2764587323
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @alyssais @K900

Thanks so much for working on this!

I think we might want this hook to be in `stdenv` as an awful lot of packages produce `.pc` files? But OTOH that does mean another tool in the bootstrap. I guess it will usually fail loudly, though, so perhaps this is fine.

I’d like to request you pick another licence, if possible; CC0 is not really designed for code, and has an explicit disclaimer against granting patent rights that has led to e.g. Fedora rejecting its use for software.
