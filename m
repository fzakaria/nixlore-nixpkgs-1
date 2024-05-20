From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: remove package
Date: Mon, 20 May 2024 20:53:41 +0000
Message-ID: <312795.c2121189568@nixpkgs.nixlore.dev>
In-Reply-To: <312795@nixpkgs.nixlore.dev>
References: <312795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312795#issuecomment-2121189568
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One mistake we did here is to not add a warning for the package that is being removed.

Are you thinking a deprecation notice shown during a rebuild or a notice in the release notes for 24.05? 

Main reason I did not do a deprecation notice for rebuilds in this PR being the short time before branch off for 24.05 and given the fact that the release line was already multi-month EOL. 

We could still get a notice into the breaking change documentation for 24.05 that k3s_1_24, k3s_1_25, and k3s_1_26 have been removed for this release.

Would probably be a good idea to start setting the deprecation notices on unstable once the release goes into maintenance mode and then delete after a set period of time once EOL. Our current documentations says we should be deleting the 1_27, 1_28, and 1_29 once 24.05 is released.
