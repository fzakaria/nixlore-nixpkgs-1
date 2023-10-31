From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-llvm-cov: 0.5.33 -> 0.5.35
Date: Tue, 31 Oct 2023 15:35:47 +0000
Message-ID: <261650.c1787468220@nixpkgs.nixlore.dev>
In-Reply-To: <261650@nixpkgs.nixlore.dev>
References: <261650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261650#issuecomment-1787468220
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that means you forgot to change the hash for `fetchFromGitHub` and you're getting a stale version of the FOD from before `leaveDotGit = true;` was set.

Anyway, I opened https://github.com/NixOS/nixpkgs/pull/264606 since it takes 2 extra seconds to open a PR after doing the work of carrying the patch through all the updates, making commits for this, and pushing them somewhere.
