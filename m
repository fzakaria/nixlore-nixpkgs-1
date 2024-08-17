From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Sat, 17 Aug 2024 18:20:51 +0000
Message-ID: <314716.c2294934222@nixpkgs.nixlore.dev>
In-Reply-To: <314716@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#issuecomment-2294934222
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't updateAutotoolsGnuConfigScriptsHook a subset of autoreconfHook, so you only need the latter?

Uh, I’m not that familiar with Autotools and related build infrastructure in Nixpkgs. I guess this is true if autoreconfHook regenerates the files that updateAutotoolsGnuConfigScriptsHook updates 😅

I’ll remove it today when I get home if I don’t fall asleep, otherwise in the morning.
