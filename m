From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sommelier
Date: Thu, 19 Sep 2024 17:27:41 +0000
Message-ID: <332332.c2361788014@nixpkgs.nixlore.dev>
In-Reply-To: <332332@nixpkgs.nixlore.dev>
References: <332332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332332#issuecomment-2361788014
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there is more than one problematic change. The one you mention (that causes a test failure) but also [`d275bc7`](https://gitlab.freedesktop.org/wayland/wayland/-/commit/d275bc7f84f1cffb62cfb31f55f00dc2c5968cc9) that causes a segfault when running the tests.

Are you able to report upstream?
