From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "stdenv: set NIX_DONT_SET_RPATH_FOR_TARGET on Darwin"
Date: Sat, 16 Nov 2024 10:10:09 +0000
Message-ID: <355667.c2480502669@nixpkgs.nixlore.dev>
In-Reply-To: <355667@nixpkgs.nixlore.dev>
References: <355667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355667#issuecomment-2480502669
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it still possible to get this in time for 24.11? It's a pretty big regression for cross-compilation. My understanding is it just reverts to 24.05 rpath behavior.
