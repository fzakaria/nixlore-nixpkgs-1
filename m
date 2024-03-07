From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [Backport release-23.11] cuda-modules
Date: Thu, 07 Mar 2024 16:38:25 +0000
Message-ID: <272784.c1983962579@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784#issuecomment-1983962579
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SomeoneSerge,
I think we can't wait until the next release, but I totally understand that there is a lot of moving around this functionality in the unstable which prevents us from just backporting all of it. So I'll continue to fix cross-build in our current state (stable 23.11 + the patch from this PR). I think a couple of our fixes would be useful in unstable too :)
