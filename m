From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: Add alsaDisableSuspension option
Date: Thu, 31 Oct 2024 09:47:31 +0000
Message-ID: <342793.c2449443884@nixpkgs.nixlore.dev>
In-Reply-To: <342793@nixpkgs.nixlore.dev>
References: <342793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342793#issuecomment-2449443884
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your answer. 

> My take on this is weird: I get why the option can be useful, but I also don't want to have options for every possible hardware quirk out there.

Makes sense. I understand why this is a compromise and I dont think I'm able to judge how frequent this particular problem is compared to how large "every possible hardware quirk" is well enough that I can form a strong opinion towards either way myself, so I'm going to happily follow yours whatever it ends up being. 😁

> Ideally we'd quirk those at Wireplumber or even ACP/UCM level...

Not sure what you mean here. That you could automatically detect the "faulty" hardware to enable the option (or other suitable fix) automatically without requiring extra configuration?
