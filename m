From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] sdl2-compat: init at 2.30.51
Date: Wed, 22 Jan 2025 21:37:58 +0000
Message-ID: <375938.r2568338733@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938#pullrequestreview-2568338733
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not *super* familiar with how sdl2-compat works, but from a quick look, I'd assume all the dlopen shenanigans from sdl3 will propagate correctly 👍 

Only other suggestion I would have is to override a current SDL2 package with this one in `passthru.tests` in order to make sure it does work as a drop-in replacement -- maybe launch it in a VM test as well
