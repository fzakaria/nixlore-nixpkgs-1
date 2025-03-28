From: "lizziemeow" <lizziemeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: 0.2.0 -> 0.3.0
Date: Fri, 28 Mar 2025 19:59:06 +0000
Message-ID: <393925.c2762327811@nixpkgs.nixlore.dev>
In-Reply-To: <393925@nixpkgs.nixlore.dev>
References: <393925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393925#issuecomment-2762327811
X-GitHub-Login: lizziemeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, didn't notice the other PR oops!

> I wonder if there's a way to pass in mupdf to prevent tdf from building the lib from source.

It seems like it relies on mupdf-rs which itself has to compile mupdf from source, so this would probably require changes to mupdf-rs itself. 

> Also I think the license changed to AGPL.

Yeah, it did, my bad!

I'm not really equipped to debug this on non-linux systems, honestly, and I'm not totally sure what the issue even is there, so I'm just going to close this PR. Thanks!
