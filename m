From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim cannot be built on darwin
Date: Fri, 10 Jan 2025 12:33:42 +0000
Message-ID: <372032.c2582609309@nixpkgs.nixlore.dev>
In-Reply-To: <372032@nixpkgs.nixlore.dev>
References: <372032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372032#issuecomment-2582609309
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fine on stable, but seems like it might be broken on unstable.

I've been doing all of my builds with ALLOW_UNSUPPORTED_PLATFORM=1 and ALLOW_BROKEN=1 to weed out actual compilation errors from manufactured ones.
