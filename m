From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix impurity without sandbox
Date: Thu, 15 Feb 2024 08:42:54 +0000
Message-ID: <288972.c1945614759@nixpkgs.nixlore.dev>
In-Reply-To: <288972@nixpkgs.nixlore.dev>
References: <288972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288972#issuecomment-1945614759
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this make it more difficult to use `cmake` as a build tool on non-NixOS systems?

Good point, I hadn't thought of that.

> Afaik `CMAKE_INSTALL_LIBDIR` is passed explicitly by `cmakeConfigurePhase`, so the default shouldn't be an issue for derivations.

Yes, I was having trouble with something that called `cmake` deep in a script.

I'll just patch that, thanks.
