From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-option` needs rewriting
Date: Mon, 20 May 2024 09:36:50 +0000
Message-ID: <293543.c2120065767@nixpkgs.nixlore.dev>
In-Reply-To: <293543@nixpkgs.nixlore.dev>
References: <293543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293543#issuecomment-2120065767
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ah, that version should support `-r` already--I tweaked it a bit since the very first draft..

I've been tweaking it a bit but wanted to make sure I'm happy with it before opening a PR, [this][1] what I have currently. It _does_ seem to work more reliably than the current C++ version though from the sporadic testing I've done so far..


[1]: https://github.com/FireyFly/nixpkgs/commit/07d901717b009e4e200ec7ed4d0e8820d011d083
