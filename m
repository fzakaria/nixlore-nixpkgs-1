From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Fri, 05 Apr 2024 23:39:37 +0000
Message-ID: <300313.c2040767551@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#issuecomment-2040767551
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, turns out shallow fetches kinda break everything.  will manually reconstruct the broken branches on top of current master and create a new PR.
