From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graphviz: drop libXaw and libXpm dependencies, fix vimdot, format
Date: Sat, 22 Mar 2025 22:08:11 +0000
Message-ID: <391802.c2745890565@nixpkgs.nixlore.dev>
In-Reply-To: <391802@nixpkgs.nixlore.dev>
References: <391802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391802#issuecomment-2745890565
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For all my preference for low-churn dependencies, lack of that dependency is even lower churn. Our current graphviz doesn't offer `xpm` output anyway, so indeed no change in functionality.
