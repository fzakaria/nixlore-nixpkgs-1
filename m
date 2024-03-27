From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix cross-compilation
Date: Wed, 27 Mar 2024 09:30:26 +0000
Message-ID: <299023.c2022305057@nixpkgs.nixlore.dev>
In-Reply-To: <299023@nixpkgs.nixlore.dev>
References: <299023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299023#issuecomment-2022305057
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just so everyone is on the same page here, @abathur is very close to having resholve working for cross #298515. He may have jumped the gun a little with migrating some of these deeper packages, but IMO the resholve approach is gonna be better in the long run, because it is more reliable at catching all the places that need to be patched.

I am fine with a different solution. It was just that this was broken for almost a month with the note that abathur was busy at the time, so I thought it would be good to at least unbreak the most important packages.
