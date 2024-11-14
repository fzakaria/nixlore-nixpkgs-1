From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "stdenv: set NIX_DONT_SET_RPATH_FOR_TARGET on Darwin"
Date: Thu, 14 Nov 2024 19:49:33 +0000
Message-ID: <355667.r2437064580@nixpkgs.nixlore.dev>
In-Reply-To: <355667@nixpkgs.nixlore.dev>
References: <355667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355667#pullrequestreview-2437064580
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good in principle but can we maybe update the comment here to be more useful about our current motivation to not uncomment it, or at least add some detail in the commit message?
