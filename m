From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.ponyc
Date: Thu, 18 Jan 2024 00:46:37 +0000
Message-ID: <281592.c1897566730@nixpkgs.nixlore.dev>
In-Reply-To: <281592@nixpkgs.nixlore.dev>
References: <281592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281592#issuecomment-1897566730
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to me.

It's in need of upgrading to 0.58 so I'll look at putting a PR in for that and, with a bit of luck it may fix the musl issue too.
