From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: update derivation hashes
Date: Thu, 01 May 2025 20:29:01 +0000
Message-ID: <403390.c2845704098@nixpkgs.nixlore.dev>
In-Reply-To: <403390@nixpkgs.nixlore.dev>
References: <403390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403390#issuecomment-2845704098
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Again, just out of curiousity: where did you find it? I find https://github.com/NixOS/nixpkgs/pull/403110/checks hard to navigate, or is it elsewhere?~~

Or do you mean there's an issue with *this* PR?

**Update:** Found it, it's with *this* PR. https://github.com/NixOS/nixpkgs/pull/403390/checks?check_run_id=41503968198. ~~Still mystified about what's going on, but I'll leave it to you experts.~~ Unlike the previous pr, the sha hash wasn't in the cache, so the ci must have actually tried to download the source.
