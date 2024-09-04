From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dwl` fails to build in custom flake
Date: Wed, 04 Sep 2024 13:06:30 +0000
Message-ID: <339520.c2328985844@nixpkgs.nixlore.dev>
In-Reply-To: <339520@nixpkgs.nixlore.dev>
References: <339520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339520#issuecomment-2328985844
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I've fixed the `wayland-scanner` issue by *not* overriding `src`. That doesn't seem right to me, alas.

The next issue is a segfault. I'm not sure if that's Nixpkgs or `dwl` related.
