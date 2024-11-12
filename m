From: "badboy" <badboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpc for *-darwin
Date: Tue, 12 Nov 2024 19:46:25 +0000
Message-ID: <355495.c2471427118@nixpkgs.nixlore.dev>
In-Reply-To: <355495@nixpkgs.nixlore.dev>
References: <355495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355495#issuecomment-2471427118
X-GitHub-Login: badboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I am not a Darwin user. But I will try some patch later.

So just adding `mesonAutoFeatures  = "auto";` works. I can send a PR for that.
Though of course on Linux it just correctly detects iconv, so it would be nice if that would work on Darwin too.
