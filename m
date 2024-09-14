From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sat, 14 Sep 2024 10:09:38 +0000
Message-ID: <314845.c2350939769@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2350939769
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think we should go ahead with this PR and merge it. The only objections to it was about `useMusl`, but this argument already exists and it's merely used here. Whether to change that to a more generic approach or not, can be a question for a different PR. Replacing pkgsStatic and the whole related toolchain here is a good thing regardless.
