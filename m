From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 29.1 -> 29.2
Date: Thu, 18 Jan 2024 14:36:35 +0000
Message-ID: <281789.c1898600729@nixpkgs.nixlore.dev>
In-Reply-To: <281789@nixpkgs.nixlore.dev>
References: <281789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281789#issuecomment-1898600729
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've sucessfully built it and tested it on `x86_64-linux`, yay!

Let me suggest adding the `backport release-23.11` tag, so that the stable release also gets the bump (it's a bugfix release, after all).
