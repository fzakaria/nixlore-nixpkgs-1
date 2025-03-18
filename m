From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] default-crate-overrides: proc-macro-crate: fix build for 3.3.0
Date: Tue, 18 Mar 2025 18:27:32 +0000
Message-ID: <390222.c2734331088@nixpkgs.nixlore.dev>
In-Reply-To: <390222@nixpkgs.nixlore.dev>
References: <390222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390222#issuecomment-2734331088
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit was originally cherry-picked from somewhere else - with `-x`. This makes the commit message contain two commit references, and thus the "Check cherry-picks" job is failing.
