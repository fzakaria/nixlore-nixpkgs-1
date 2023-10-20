From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] CUDA EULA references
Date: Fri, 20 Oct 2023 09:38:31 +0000
Message-ID: <261720.c1772406608@nixpkgs.nixlore.dev>
In-Reply-To: <261720@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720#issuecomment-1772406608
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why put these in lib.licenses when they all apply to only a single package?

I'd be more than happy to inline all of these definitions! The question is, is it the declared purpose of `lib.licenses` to be the comprehensive index of all licenses referenced in the repo?

E.g. @AndersonTorres just above:
> Well, if there are two possibilities, then it should be an extra entry on the licenses - something like nvidiaCudaRedistributable

This is also how @tbenst populated their own [PR](https://github.com/NixOS/nixpkgs/pull/76233)

P.S. It's not a single package, but a single recipe/expression reused for a bunch of packages 🙃
