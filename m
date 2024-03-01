From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.6.0 -> 2.6.2
Date: Fri, 01 Mar 2024 15:59:27 +0000
Message-ID: <292430.c1973444203@nixpkgs.nixlore.dev>
In-Reply-To: <292430@nixpkgs.nixlore.dev>
References: <292430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292430#issuecomment-1973444203
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built expat and its package tests for x86_64-linux, aarch64-linux.
Darwin still builds the package itself (with stdenv, bootstrap version was built without any problems in the process, not sure how to call it separately).

nixpkgs-review looks like a stretch, planning to rebuild almost everything.
