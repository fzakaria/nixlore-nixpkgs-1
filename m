From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo,clippy,rustc,rustfmt: 1.80.1 -> 1.81.0
Date: Fri, 06 Sep 2024 13:12:37 +0000
Message-ID: <339854.c2334025399@nixpkgs.nixlore.dev>
In-Reply-To: <339854@nixpkgs.nixlore.dev>
References: <339854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339854#issuecomment-2334025399
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `fastCross` cross compilation.  I'm investigating, but worst case we can just disable that, and cross compiling will mean having to compile a whole new rustc again.
