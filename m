From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 14 Jan 2025 09:42:06 +0000
Message-ID: <367229.c2589449559@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2589449559
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also have a lot of applications fail when running nixpkgs-review is this normal?

I only see a test failure in kitty, and another test failure in a fish plugin (pure), so I definitely wouldn't qualify that as "a lot".
For both we'd need to either make an issue upstream so that they fix their tests to be compatible (or they can make an issue against fish if these are actual regressions), or we can simply disable those tests in nixpkgs.
