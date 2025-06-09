From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: fix random errors
Date: Mon, 09 Jun 2025 06:20:36 +0000
Message-ID: <413239.c2954769749@nixpkgs.nixlore.dev>
In-Reply-To: <413239@nixpkgs.nixlore.dev>
References: <413239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413239#issuecomment-2954769749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have happened after the fix, too: https://github.com/NixOS/nixpkgs/actions/runs/15426171510/job/43413501065

This was after merging this PR and shows the temp path used here. It seems like it happened less frequently, though, I had to go back quite a few failed workflows to find this.
