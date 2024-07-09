From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: thefuck 3.32
Date: Tue, 09 Jul 2024 14:47:30 +0000
Message-ID: <325799.c2217928135@nixpkgs.nixlore.dev>
In-Reply-To: <325799@nixpkgs.nixlore.dev>
References: <325799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325799#issuecomment-2217928135
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened due to recent shift to Python 3.12 in Nixpkgs.

> Seems fixable by moving to an unstable rev [nvbn/thefuck@0420442](https://github.com/nvbn/thefuck/commit/0420442e778dd7bc53bdbdb50278eea2c207dc74)

Mind backporting it then?
