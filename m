From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.6.3
Date: Thu, 17 Oct 2024 00:39:46 +0000
Message-ID: <344306.c2418252335@nixpkgs.nixlore.dev>
In-Reply-To: <344306@nixpkgs.nixlore.dev>
References: <344306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344306#issuecomment-2418252335
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg's nixfmt complaints would need to be addressed, but otherwise I think this is mergeable. But @cfhammill could you provide some input on what is the benefit of adding flash_attn to Nixpkgs, are there any reverse dependencies that need it or just a particular user-base? There's already an implementation of flash attention in pytorch, so there must be something specific about this upstream? Thanks
