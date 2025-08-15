From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Fri, 15 Aug 2025 20:05:47 +0000
Message-ID: <417048.c3192593378@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3192593378
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see now that there is a comment about the vendored lockfile. How would we keep this lockfile up to date? And there is no way to do the needed changes at build time during the patch phase without vendoring the lock file?

A quick search in the repo suggests that we only have a handful of vendored yarn.lock files, so most other packages seem to be able to avoid vendoring lock files.
