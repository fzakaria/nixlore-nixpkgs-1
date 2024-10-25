From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Fri, 25 Oct 2024 12:37:42 +0000
Message-ID: <350909.c2437669158@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2437669158
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To sum up: native-image doesn't work on darwin anymore without additional flags telling it to preserve some environment variables used by cc wrappers. If cc is set to native xcode compiler, not the nix provided one, it works.

I personally don't think I can make further contributions into nixpkgs, I don't have enough expertise with nix commit formatting and code formatting conventions,  my previous experience was enough to deter me from any further attempts.

At least I have a workaround which I can apply to my private fork.
