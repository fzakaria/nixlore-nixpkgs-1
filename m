From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Fri, 24 May 2024 13:52:58 +0000
Message-ID: <301472.c2129596279@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2129596279
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I had misunderstood `apply` as something the option *setter* supplied, rather than the option *provider*. I still think the ability to pass a magic value that essentially says "give me whatever value this would have been, and let me modify it" as a module *user* would be cool, but that's something for perhaps a different issue another day (if I ever get around to raising it), so please do disregard my earlier comment.
