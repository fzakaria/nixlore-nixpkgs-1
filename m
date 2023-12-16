From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.caldav: override xandikos to use the same python version
Date: Sat, 16 Dec 2023 19:03:13 +0000
Message-ID: <274788.r1785256630@nixpkgs.nixlore.dev>
In-Reply-To: <274788@nixpkgs.nixlore.dev>
References: <274788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274788#pullrequestreview-1785256630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't make sense. It *is* an application.
Let's override `python3Packages` instead.
