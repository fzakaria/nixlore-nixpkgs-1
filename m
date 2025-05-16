From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pygame{,-ce}: migrate to sdl2-compat
Date: Fri, 16 May 2025 21:33:09 +0000
Message-ID: <407732.c2887712975@nixpkgs.nixlore.dev>
In-Reply-To: <407732@nixpkgs.nixlore.dev>
References: <407732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407732#issuecomment-2887712975
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work here! Reporting issues upstream and even contributing patches, well done!
Once we get this merged we'll have nothing depend on `SDL2_classic`, meaning we can finally do some much-needed cleanup. I am currently building this on x86_64-linux.

I'll poke at an actual running pygame tomorrow.
