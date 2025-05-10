From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snappy: 1.2.1 -> 1.2.2
Date: Sat, 10 May 2025 12:22:33 +0000
Message-ID: <394132.c2868820677@nixpkgs.nixlore.dev>
In-Reply-To: <394132@nixpkgs.nixlore.dev>
References: <394132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394132#issuecomment-2868820677
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the revert sounds reasonable. Proposed as:
- https://github.com/NixOS/nixpkgs/pull/405879

I suspect the new version stopped installing the header. I'll look in more detail a bit later.
