From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Fri, 21 Jun 2024 20:35:47 +0000
Message-ID: <321559.c2183419919@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2183419919
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still confused why this was breaking in the first place... Do we have a sense of what's going on with these hashes? It seems that every once in a while we get a report that the hashes are wrong even though they build fine for others.
