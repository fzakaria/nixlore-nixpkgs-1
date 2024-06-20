From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: fix build, move to by-name
Date: Thu, 20 Jun 2024 13:04:48 +0000
Message-ID: <321236.c2180633557@nixpkgs.nixlore.dev>
In-Reply-To: <321236@nixpkgs.nixlore.dev>
References: <321236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321236#issuecomment-2180633557
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But electron 28 reached EOL.

I had unpinned electron (30). But then, wegank told me to pin it to upstream. Then, it is EOL.
This has to be fixed at upstream.

Still the process here is correctly defined now.
So it is worth merging as is. (And make a new PR when upstream decides to bump electron.)
