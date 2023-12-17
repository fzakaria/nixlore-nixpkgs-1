From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.73.1 -> 0.74.0
Date: Sun, 17 Dec 2023 18:12:46 +0000
Message-ID: <275007.c1859240510@nixpkgs.nixlore.dev>
In-Reply-To: <275007@nixpkgs.nixlore.dev>
References: <275007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275007#issuecomment-1859240510
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio Thanks for the feedback! I'm having problems building it locally so maybe my local build hasn't errored about the yarn.lock file yet.

As for the postgres backport error, this is a solid point. I'm pretty new to contributing to nixpkgs, do you know of any examples where we've emitted these sorts of warnings directly? I know nix build can emit warnings (I've seen it) so that might be 1/2 of the strategy (the other half being updating the docs).
