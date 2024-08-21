From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numba: fix compatibility with numpy 2.0.1
Date: Wed, 21 Aug 2024 07:36:02 +0000
Message-ID: <336281.c2301349754@nixpkgs.nixlore.dev>
In-Reply-To: <336281@nixpkgs.nixlore.dev>
References: <336281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336281#issuecomment-2301349754
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but I wonder if it would be possible to make this compatible with numpy 2.1 although https://github.com/numba/numba/issues/9708 ... I have a few questions from numba users: You use both numpy_2 and numpy_1 for the build... How does it work? I noticed that removing `numpy_2` makes the build fail, but OTH upstream states in their `setup.py` that very low numpy_1 versions are supported...
