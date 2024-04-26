From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-tools.rust-synapse-compress-state: 0.1.3 -> 0.1.4
Date: Fri, 26 Apr 2024 10:04:25 +0000
Message-ID: <303704.c2079057860@nixpkgs.nixlore.dev>
In-Reply-To: <303704@nixpkgs.nixlore.dev>
References: <303704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303704#issuecomment-2079057860
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What’s the issue with the lock file? I have no clue of rust packaging best practices. That’s a lot of data to check-in. Is this the recommended way now? Is there a reason that the cargoHash solution does not work anymore?
> 
> Edit: I have been notified that the lock file is needed because a dependency is a git reference with missing hash.

I pinned the git reference dependency upstream, so the next version of the package won't need the Cargo lock hopefully.
