From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: add hyper support
Date: Wed, 20 Nov 2024 12:54:41 +0000
Message-ID: <357552.r2448540153@nixpkgs.nixlore.dev>
In-Reply-To: <357552@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552#pullrequestreview-2448540153
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since it's actually `false`, we are not shipping curl with hyper, unlike what [the post](https://seanmonstar.com/blog/hyper-in-curl-needs-a-champion/) wants.

I would let the issue stay open and change the issue title to "curl: move to the hyper backend".
I think it's great to add the support by default, once it is stable, that is.
