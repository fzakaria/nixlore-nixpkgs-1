From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Wed, 26 Mar 2025 15:53:23 +0000
Message-ID: <393213.c2754918459@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2754918459
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had more discussions with LLVM people on their Discord server on the Apple triple. It's basically expected that in Darwin environments, it's only the Apple triple. Considering that, I think it'd be difficult to work around it. It'd require additional patches to be maintained which likely wouldn't get accepted upstream. So it seems like the best course here is to have to just work with Apple's triple.
