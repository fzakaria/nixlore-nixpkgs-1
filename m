From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sip: 6.8.0 -> 6.8.1
Date: Wed, 24 Jan 2024 02:35:11 +0000
Message-ID: <281180.c1907250637@nixpkgs.nixlore.dev>
In-Reply-To: <281180@nixpkgs.nixlore.dev>
References: <281180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281180#issuecomment-1907250637
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > see if pythonPackages.poppler-qt5 builds on aarch64-darwin even with this change, maybe try ofborg ?
> 
> That shouldn't change whether the attribute 'tests' exists. Anyway: @ofborg build python3Packages.poppler-qt5

I've seen that error before, when one of tests dependencies was not supported on that platform, I assumed it's normal
