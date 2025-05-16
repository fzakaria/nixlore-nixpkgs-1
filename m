From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold 2.39 segfault on darwin
Date: Fri, 16 May 2025 17:07:11 +0000
Message-ID: <407674.c2887264508@nixpkgs.nixlore.dev>
In-Reply-To: <407674@nixpkgs.nixlore.dev>
References: <407674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407674#issuecomment-2887264508
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it was set to broken because it was failing to build (due to segfaulting during final install checks). I can open a bug report if that is more appropriate.
