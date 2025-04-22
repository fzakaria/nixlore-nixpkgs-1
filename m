From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting/confusing documentation regarding vendoring patches
Date: Tue, 22 Apr 2025 20:19:19 +0000
Message-ID: <400873.c2822384775@nixpkgs.nixlore.dev>
In-Reply-To: <400873@nixpkgs.nixlore.dev>
References: <400873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400873#issuecomment-2822384775
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the former, we should test if that URL still works, say, if the fork's branch is rebased/deleted or if even the fork is deleted.

They stop working and return 406 after rebase, e.g.,
https://github.com/NixOS/nixpkgs/pull/386360/commits/303f774ee087fcf669dc8f36c49735868c5ad006.patch
but still reachable via 
`https://github.com/NixOS/nixpkgs/commit/303f774ee087fcf669dc8f36c49735868c5ad006`
