From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: 1.8.0 -> 2.3.1
Date: Sun, 31 Dec 2023 22:39:35 +0000
Message-ID: <277934.c1873048723@nixpkgs.nixlore.dev>
In-Reply-To: <277934@nixpkgs.nixlore.dev>
References: <277934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277934#issuecomment-1873048723
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe none of the 5 packages that failed to build are actually related to this PR.  One is an OBS plugin that failed because it's not finding `uthash/uthash.h`, but that isn't a frei0r file.  The other 4 are the fairseq neural-network python library that has nothing to do with frei0r.
