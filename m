From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stockfish: 17 -> 17.1 by adding updateScript
Date: Tue, 27 May 2025 03:22:41 +0000
Message-ID: <409849.c2910986619@nixpkgs.nixlore.dev>
In-Reply-To: <409849@nixpkgs.nixlore.dev>
References: <409849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409849#issuecomment-2910986619
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ornicar Could you take a look at this PR?

Since you are [listed as a package maintinaer](https://github.com/NixOS/nixpkgs/blob/008cead9d3629bd89fc6fb191b0fa125ba7c0d1c/pkgs/by-name/st/stockfish/package.nix#L75-L79) and have [updated it to the current version](https://github.com/NixOS/nixpkgs/pull/340473), I was hoping the nix-owners bot would assign you as a reviewer. However, it seems there's an issue with the assignment, possibly related to this line. https://github.com/NixOS/nixpkgs/blob/008cead9d3629bd89fc6fb191b0fa125ba7c0d1c/ci/request-reviews/request-reviewers.sh#L66
