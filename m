From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bind-9.18.25 (nixpkgs/master)
Date: Sun, 24 Mar 2024 11:11:23 +0000
Message-ID: <298475.c2016773891@nixpkgs.nixlore.dev>
In-Reply-To: <298475@nixpkgs.nixlore.dev>
References: <298475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298475#issuecomment-2016773891
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird - it passed for me on all platforms I tried too.

We should probably deal with this before next update, because it will cause pain for nixpkgs developers, who frequently need to rebuild _everything_.
