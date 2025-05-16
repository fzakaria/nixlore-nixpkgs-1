From: "krad246" <krad246@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Fri, 16 May 2025 20:05:36 +0000
Message-ID: <402079.c2887583855@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2887583855
X-GitHub-Login: krad246
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > aarch64-darwin should not have a problem with 20.19.x the problem for now exists only for x86_64 platform
> 
> That's incorrect, both ARM and x64 are affected on stable – it's not architecture related, it's related to Apple changing the expected error output in macOS 15.4. I think there's a confusion, your previous messages mention `master` and the unstable channel, which is not what this issue is about.

Yeah I am getting hit while on 24.11 on aarch64-darwin which is demonstrable evidence against the initial assertion
