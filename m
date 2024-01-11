From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xsdata: 23.8 -> 24.1
Date: Thu, 11 Jan 2024 21:31:24 +0000
Message-ID: <280298.c1887998048@nixpkgs.nixlore.dev>
In-Reply-To: <280298@nixpkgs.nixlore.dev>
References: <280298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280298#issuecomment-1887998048
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really get why `ruff` is needed now and my mailserver now depends on a python linter/formatter (I've seen the code, I mean the reasoning), but 17M in a ~200M closure of Python code doesn't matter much, so that's not a hill I'd like to die on.
