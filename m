From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: switch back to isolated config with env vars turned on
Date: Fri, 10 Nov 2023 14:21:48 +0000
Message-ID: <266498.c1805828745@nixpkgs.nixlore.dev>
In-Reply-To: <266498@nixpkgs.nixlore.dev>
References: <266498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266498#issuecomment-1805828745
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Usually I prefer a passsthru smoke-test, like in Spigot package.

Is there a actual technical reason or is this a personal opinion of yours?
`installCheckPhase` is intended for exactly this kind of thing and splitting it out into a extra derivation like in the spigot package seems like it is adding unnecessary overhead
