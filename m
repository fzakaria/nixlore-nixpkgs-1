From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Moneydance
Date: Wed, 24 Jan 2024 16:28:50 +0000
Message-ID: <277931.c1908486699@nixpkgs.nixlore.dev>
In-Reply-To: <277931@nixpkgs.nixlore.dev>
References: <277931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277931#issuecomment-1908486699
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Excellent work packaging it! Regarding your problems, here are my 2 cents:

1. Moneydance doesn't have stable download URLs AFAICT. I'm going to open a ticket with them to see if they can help me with that.

I don't know if there is something you can do about. The same issue can be found with other packages, like the Yandex browser where they keep only 1 deb version, so the recipe must be updated every time a new version gets pushed upstream. That is how the upstream does things and having to rely on other 3rd parties that stores multiple versions might not be secure enough for some users.

2. Something about the JRE and JavaFX, explained in my rant in the commit message. That's going to be a bit more complicated. I'm hoping someone on NixOS Discourse will have some pointers.

I think a good idea for this would be to create a PR (if you'd like to upstream your work), and see if the current solution is good enough.
