From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce stub-ld build time closure
Date: Tue, 14 Jan 2025 16:56:58 +0000
Message-ID: <373776.c2590565372@nixpkgs.nixlore.dev>
In-Reply-To: <373776@nixpkgs.nixlore.dev>
References: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776#issuecomment-2590565372
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no particularly compelling reason why it's `pkgsStatic`. I needed the result to be statically linked, and that was how I knew to do it. Nothing more. No doubt there are much better ways to do it, and I really wasn't considering build closure size when I implemented it.

I agree that for this, it makes sense to do something more basic to reduce the build closure, but it's outside my expertise to do so.
