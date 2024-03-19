From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Tue, 19 Mar 2024 20:47:04 +0000
Message-ID: <264126.c2008100455@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2008100455
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/commit/08988c0621692344bb489e8b80ee2212fd0b2377: For future reference: Is there any issue fetching patches from PRs? Unsure if these have the same permalink guarantees as commits

no they don't. if the PR is force pushed, then the hash is invalidated. You can fetch the commit of the PR, but even though the commit hash cannot be invalidated, the commit can be gc-ed and disappear if the PR is closed or force-pushed. So for non-merged-yet PRs the only truly future proof way is vendoring the patch.
