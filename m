From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Sat, 26 Apr 2025 20:55:23 +0000
Message-ID: <401420.c2832610597@nixpkgs.nixlore.dev>
In-Reply-To: <401420@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#issuecomment-2832610597
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I agree in principle, but it's not the case that they're _both_ optional. `encryption.tag` in the config has to be set to either `KEYRING` or `GPG`, the former being the default. So the package is in fact broken without either of them.
> 
> Ah, I had forgotten about that. Let's go with package options, then.

Okay, I've updated the PR. Thanks for the feedback!
