From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 3.1.2 -> 3.2.0, linux audio fix
Date: Tue, 29 Apr 2025 21:15:12 +0000
Message-ID: <401236.c2840266489@nixpkgs.nixlore.dev>
In-Reply-To: <401236@nixpkgs.nixlore.dev>
References: <401236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401236#issuecomment-2840266489
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the old version probably has the same issue - it likely requires a not-too-uncommon NixOS system setup to run, but we obviously shouldn't take that as a given. The question remains how we decide which of the 3 libraries I mentioned we should use/default to.

One more tiny nitpick I forgot about - it seems like the build only ever uses a single processor core. Not a big deal given the small size of the code, but multi-core builds would be nice to have if it's not a lot of effort.
