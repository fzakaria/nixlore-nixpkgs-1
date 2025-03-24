From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: add libtorrent dependency
Date: Mon, 24 Mar 2025 22:51:43 +0000
Message-ID: <391999.c2749572399@nixpkgs.nixlore.dev>
In-Reply-To: <391999@nixpkgs.nixlore.dev>
References: <391999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391999#issuecomment-2749572399
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that'll work.  I tried installing `transmission-rpc` in my user environment, and it can't find it.  Maybe it will work in the system environment?  I couldn't find any examples in nixpkgs of dependencies being added to an environment like that.  All the examples I could find passed the optional dependencies through `dependencies`, so they make it into the wrapper.

In any case, it'll still force users to make a configuration change and make the flexget module more cumbersome to use.  I don't think it's worth it personally.
