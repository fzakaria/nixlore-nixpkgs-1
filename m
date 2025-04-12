From: "azmeuk" <azmeuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.authlib: 1.5.1 -> 1.5.2
Date: Sat, 12 Apr 2025 11:01:33 +0000
Message-ID: <395671.c2798786358@nixpkgs.nixlore.dev>
In-Reply-To: <395671@nixpkgs.nixlore.dev>
References: <395671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395671#issuecomment-2798786358
X-GitHub-Login: azmeuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm worried this just means canaille right now is already broken in nixpkgs.

The recent Authlib version breaks the test suite because some errors messages have changed, but it should not affect the behavior of Canaille otherwise. (I am co-maintainer of Authlib).
