From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid dependency loop?
Date: Sat, 30 Mar 2024 21:31:36 +0000
Message-ID: <300194.c2028473552@nixpkgs.nixlore.dev>
In-Reply-To: <300194@nixpkgs.nixlore.dev>
References: <300194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300194#issuecomment-2028473552
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct answer: don't do this

hacky answer: either make a single derivation that outputs both packages, or hack something together with overlays and/or placeholder (probably will require 3 derivations)
