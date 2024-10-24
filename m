From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 13:57:00 +0000
Message-ID: <350736.c2435371402@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2435371402
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve renamed the parameter to `openjfx_jdk`, i.e. “the version of OpenJFX to use with this JDK”, following the naming convention for multi‐version packages and preferring `jdk` over `openjdk` like `jdk-bootstrap` in the vague hopes that there could be uniformity between different possible JDKs in the interface here. I don’t really like that parameter name at all, but I didn’t get enough sleep to think of a better one, the deadline for breaking changes is in about 10 hours, and it’s likely there will be other breaking changes in 25.05 as I do a larger clean‐up, so I think bikeshedding can wait until then unless anyone *really* hates the name.

This should be ready to merge once ofborg says no rebuilds.
