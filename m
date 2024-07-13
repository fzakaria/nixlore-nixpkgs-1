From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Lampray
Date: Sat, 13 Jul 2024 22:29:37 +0000
Message-ID: <304065.c2227120076@nixpkgs.nixlore.dev>
In-Reply-To: <304065@nixpkgs.nixlore.dev>
References: <304065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304065#issuecomment-2227120076
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that Lampray in its current state is suitable for packaging in Nixpkgs: the repo contains [pre-compiled third-party libraries](https://github.com/CHollingworth/Lampray/tree/master/third-party/bit7z/lib/x64) and other oddities, not to mention the code quality is questionable at best.

In the meantime, I wrote a [derivation](https://gist.github.com/azahi/17f8ad4454cef848370d5a441090fc0f) for it, feel free to use it as you see fit.
