From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 14:16:45 +0000
Message-ID: <395576.r2779977409@nixpkgs.nixlore.dev>
In-Reply-To: <395576@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#pullrequestreview-2779977409
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you still do the rename in here, it would be good to do that rename in a separate commit, so that we're not seeing one file removed, one file added, but just a rename here. This will allow us to see the actual changes made as part of the update and it will allow git blame to work properly down the road etc.
