From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 22 Mar 2024 16:03:43 +0000
Message-ID: <294347.c2015415333@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2015415333
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> meta.repository is an attribute suitable for srcs, especially those made from fetchFrom.*. The outer derivation can/should inherit it, instead of overloading src.meta.homepage.

i can try to make `fetchFrom*` set `src.meta.repository` in addition to `src.meta.homepage`, but removing an existing field seems like a great way to break existing tools.
