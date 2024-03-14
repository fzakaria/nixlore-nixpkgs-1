From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Thu, 14 Mar 2024 20:59:05 +0000
Message-ID: <295973.c1998474073@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973#issuecomment-1998474073
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't judge for the validity of the motivation for this change, but at least there should be a comment about in the code, since this is a very subtle thing which may regress on the next refactoring. If there is the possibility of adding regression tests, that would be even better.
