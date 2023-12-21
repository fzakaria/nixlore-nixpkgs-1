From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foliate: 3.0.1 -> 4
Date: Thu, 21 Dec 2023 15:09:01 +0000
Message-ID: <275568.c1866449291@nixpkgs.nixlore.dev>
In-Reply-To: <275568@nixpkgs.nixlore.dev>
References: <275568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275568#issuecomment-1866449291
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we'll propably have to use `rev = "refs/tags/${version}";` instead of `rev = version;` to fix this?
