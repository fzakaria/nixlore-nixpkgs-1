From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: Automatically label CI changes for backport to 25.05
Date: Fri, 16 May 2025 21:33:19 +0000
Message-ID: <407703.c2887713177@nixpkgs.nixlore.dev>
In-Reply-To: <407703@nixpkgs.nixlore.dev>
References: <407703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407703#issuecomment-2887713177
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the PRs apply cleanly, yes.

But when they do not, it's easier to backport the PR which already had some conflicts resolved.
