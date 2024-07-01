From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Mon, 01 Jul 2024 22:21:36 +0000
Message-ID: <323675.c2201187697@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2201187697
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random thoughts:
1. I agree that `impure` is a bit confusing: implies the existence of a pure option, and isn't immediately obvious to me in what sense it is "impure". Also worth bearing in mind that this will be the official, recommended setting.
2. I like the term "accelerator". It's future proof, captures the essence of what is actually happening (afaiu), and is an increasingly popular term in the ML/computing/GPU/TPU/etc world since GPUs aren't really about graphics anymore.
3. I'm not too concerned about search-ability. I figure most everyone will be finding these options via googling and finding things on the wiki and/or manual. Search engines are already smart enough to find the right options on the right pages despite currently having a name that doesn't match function.
4. Seems to me that part of the challenge here is that we've put a lot of varied software behind a single config flag. Could we split this up into multiple flags with smaller scope?
5. tbh I don't feel the name matters all that much. At least just about anything will be an improvement over `hardware.opengl.enable`.
