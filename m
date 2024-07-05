From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.14.17 -> 3.0.12
Date: Fri, 05 Jul 2024 15:31:13 +0000
Message-ID: <324551.c2211073168@nixpkgs.nixlore.dev>
In-Reply-To: <324551@nixpkgs.nixlore.dev>
References: <324551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324551#issuecomment-2211073168
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot_20240705_112523](https://github.com/NixOS/nixpkgs/assets/7755101/4530db65-11f6-4fed-82b4-315142f197ed)

:sob:

i'm impacted by this and this is very detrimental to my workflow... (as a temporary workaround ... app image here we come?)

but i can't suggest that we force a major upgrade on users during the `24.05` cycle unless for security reasons... that doesn't seem right
so we can let users pull down an unstable channel/flake input on top of their stable channel/flake input, or, we can offer `joplin-desktop-2_4` and `joplin-desktop_3_0`...

not sure what we expect is the most desirable option here - what is upstream planning to do with `2.x` series? if they are entirely abandoning it then this is not great as `joplin` can be a security issue if you use it with any cloud stuff

of course some people can use it without any cloud stuff at all and then i guess they are probably ok to do whatever

many questions... :thinking:
