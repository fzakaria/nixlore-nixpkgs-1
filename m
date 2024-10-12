From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Sat, 12 Oct 2024 08:59:09 +0000
Message-ID: <342082.c2408465689@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2408465689
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem with LVM going back years.

I won't link anything as to not clutter up the thread, but if you do a quick search you can see results from over 10 years ago.

Strange thing is that I didn't have (or didn't notice) this recently.

Could be a Nix thing, or up streaming merge that's recently manifested.

Anyone fancy doing a binary search on their boot configs?
