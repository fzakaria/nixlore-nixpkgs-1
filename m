From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Sun, 11 May 2025 09:44:00 +0000
Message-ID: <396451.r2831324730@nixpkgs.nixlore.dev>
In-Reply-To: <396451@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#pullrequestreview-2831324730
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With the recent changes around running more checks via `treefmt` (#405684) and future changes about being able to run most of CI locally (#404466), we need to rethink the workflow part of this. Since this is static analysis of code, I think it would fit in with `treefmt` very nicely.

I'm just not sure how we can report results to upload to GitHub from `fmt.check`, I have not looked into treefmt / treefmt-nix too much, yet.
