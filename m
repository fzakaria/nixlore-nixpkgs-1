From: "francojc" <francojc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable: xorg-server fails to build on macos
Date: Thu, 19 Dec 2024 01:59:18 +0000
Message-ID: <359772.c2552614278@nixpkgs.nixlore.dev>
In-Reply-To: <359772@nixpkgs.nixlore.dev>
References: <359772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359772#issuecomment-2552614278
X-GitHub-Login: francojc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my flake (on the unstable branch) and also got this error. I tracked down `xquartz` in my home-manager packages as the culprit that is pulling in xorg-server --which I believe is for Linux --not sure on that front. But if you also have `xquartz`, you might try commenting it out and rebuilding to see if that works for you.
