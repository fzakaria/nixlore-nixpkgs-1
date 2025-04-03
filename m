From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 13:08:30 +0000
Message-ID: <395689.c2775735769@nixpkgs.nixlore.dev>
In-Reply-To: <395689@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689#issuecomment-2775735769
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be a good idea to use the postFetch hook, extract the commit it, then delete the .git directory ? This would prevent the .git directory in subsequent phases. WDYT?

That would still leave the problems described in https://github.com/NixOS/nixpkgs/issues/8567 though. For now I've changed the PR to use the output path hash as GID instead of the git commit hash
