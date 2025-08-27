From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Wed, 27 Aug 2025 18:25:37 +0000
Message-ID: <413932.c3229275563@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3229275563
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have basically given up at this point on framework 13 with amd. I am back to forced 6.6.91 which is the only kernel that works perfectly and which I can recommend. Every version I've tried since then is broken in some way, the latest ones freezing after restore from hibernate every few tens of attempts, which is basically undebuggable and unreproducible.
