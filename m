From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: fix 1.5.0-beta.7 hash
Date: Sun, 24 Nov 2024 03:20:27 +0000
Message-ID: <356610.c2495777476@nixpkgs.nixlore.dev>
In-Reply-To: <356610@nixpkgs.nixlore.dev>
References: <356610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356610#issuecomment-2495777476
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds thanks for looking at this!

Unfortunately I just realized that upstream force-pushed to a tag that they have already released, again, after I opened this PR. So the build breaks again.. I opened #358608 to address this.
