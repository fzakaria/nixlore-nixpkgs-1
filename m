From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Sat, 08 Feb 2025 19:37:53 +0000
Message-ID: <375144.c2645915562@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2645915562
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks XWayland support in Qtile. We were already tracking the problem in https://github.com/NixOS/nixpkgs/pull/371737 and https://github.com/qtile/qtile/issues/5101 and this PR just blindly updated Qtile without looking at it.
Can we revert the `qtile` and `qtile-extras` updates done by this PR?
