From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: default enableEGL to true
Date: Mon, 22 Jul 2024 22:42:57 +0000
Message-ID: <328907.c2243934958@nixpkgs.nixlore.dev>
In-Reply-To: <328907@nixpkgs.nixlore.dev>
References: <328907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328907#issuecomment-2243934958
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(replying because I posted an approval)

> GLEW is ancient, and extremely finicky,

IMO not a very good reason to fear touching things or to keep surprising and undocumented defaults. Maybe now we can at least add a warning comment

>  regressed mangoapp, and by extension gamescope-session/Jovian. glewInit() simply fails.

It's sad there wasn't any passthru tests to show these before merging. I wonder if it's something we could test within a sandbox or something hardware-specific

> why?

There was an app which used GLEW and EGL. Attempting to update the default seems like a reasonable upkeep move

> Needs more investigation either way.

👍🏻 and thanks for promptly reverting
