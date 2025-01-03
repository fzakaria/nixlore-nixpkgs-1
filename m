From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [Backport release-24.11] workflows/eval: Request reviews from changed package maintainers
Date: Fri, 03 Jan 2025 20:54:26 +0000
Message-ID: <370709.c2569802964@nixpkgs.nixlore.dev>
In-Reply-To: <370709@nixpkgs.nixlore.dev>
References: <370709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370709#issuecomment-2569802964
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, what happens here: The first commit adds the `touchedFilesJson` argument, but runs the command against the base branch. This can only pass after merging. I assume the original PR failed the same way.
