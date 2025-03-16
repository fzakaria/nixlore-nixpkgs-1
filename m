From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix _ctypes build on darwin
Date: Sun, 16 Mar 2025 19:25:05 +0000
Message-ID: <390454.c2727607049@nixpkgs.nixlore.dev>
In-Reply-To: <390454@nixpkgs.nixlore.dev>
References: <390454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390454#issuecomment-2727607049
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I pushed this to staging assuming it would obviously trigger the 500+ rebuilds threshold; but I forgot it's for python3.11 only and only for darwin; so probably could also go into master branch. Not sure if I should rebase it now.~~

Looks like labeller is wrong though; locally, `nixpkgs-review` attempts to rebuild a lot of packages (~5000).
