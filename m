From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 06 Dec 2024 19:59:31 +0000
Message-ID: <351010.c2524056438@nixpkgs.nixlore.dev>
In-Reply-To: <351010@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#issuecomment-2524056438
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst I opened [a new issue](https://github.com/NixOS/nixpkgs/issues/362550) to track the winpthreads failure and put my initial work into there. I have been able to work around the build failure, but it required me to change which C library all of the MinGW stack was building against. So that seems a *tad* drastic.
