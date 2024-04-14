From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Sun, 14 Apr 2024 10:39:53 +0000
Message-ID: <301039.r1999538862@nixpkgs.nixlore.dev>
In-Reply-To: <301039@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#pullrequestreview-1999538862
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can be a bit more clear about what's represented.
Half bytes seem like a mistake we should catch.
Sorry to drag this out, but it's important for types to have a clear meaning and to be precise about it.
Types are of such a nature that all the details will be depended on rather soon, and not just here in the `nixpkgs` repo. I'm not trying to be obsessive for no good reason :)
