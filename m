From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.7.2 -> 0.8.2
Date: Thu, 03 Apr 2025 16:24:56 +0000
Message-ID: <395559.c2776338272@nixpkgs.nixlore.dev>
In-Reply-To: <395559@nixpkgs.nixlore.dev>
References: <395559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395559#issuecomment-2776338272
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Interestingly enough, jjui stopped loading the log with this PR. It builds, but when run, I am stuck on loading, no matter which repository (both small and large ones) I open jjui in. I presume you all approving the PR have not had this issue?
> 
> FWIW, it worked for me on my repo

Thanks for confirming. I discovered that something in my jj config breaks loading jjui. Debugging what it is now. (See https://github.com/idursun/jjui/issues/40 for a temporary workaround.)

I think we can merge this update PR now. And continue resolving the version and potentially the explicit subpackages issues in later PRs.
