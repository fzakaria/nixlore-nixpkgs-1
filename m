From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Videos don't play - hardware video decoding using libva fails on nvidia
Date: Sun, 27 Apr 2025 00:31:36 +0000
Message-ID: <401985.c2832822438@nixpkgs.nixlore.dev>
In-Reply-To: <401985@nixpkgs.nixlore.dev>
References: <401985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401985#issuecomment-2832822438
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing has changed about the exception for `/run/opengl-drivers/lib` in Firefox. I'm wondering if you could pinpoint or even bisect the nixpkgs version when this broke.

It is unclear why one brother works and the other doesn't when they use the same libva.
