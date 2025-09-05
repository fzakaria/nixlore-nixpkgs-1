From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Fri, 05 Sep 2025 00:01:51 +0000
Message-ID: <404663.c3256508943@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3256508943
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think downloading the binaries directly would prevent reproducibility if the links were no longer available at some point.

And if I'm not mistaken, builds from source for existing packages shouldn't be a problem either with Nix' caching system, because as a user you simply download the cached version and don't have to build everything again yourself.

Just an idea, but perhaps secure boot can be linked by default to the permission for unfree packages and still remain optionally overridable if necessary.
