From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: fix permissions of file copied from store
Date: Fri, 19 Apr 2024 09:49:03 +0000
Message-ID: <289575.c2066222930@nixpkgs.nixlore.dev>
In-Reply-To: <289575@nixpkgs.nixlore.dev>
References: <289575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289575#issuecomment-2066222930
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I am a bit lost here; to what should `meta.platforms` be changed? And why?

If it is because of OfBorg skipping/failing the darwin build, that seems to be happening for some time now (at least the OfBorg runs on the recent commits to Isabelle seem to do that too), and Hydra successfully builds Isabelle for dawin anyways.
