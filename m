From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Fri, 29 Nov 2024 07:29:24 +0000
Message-ID: <352976.c2507233671@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2507233671
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I re-built from the PR, and the broken packages now build. More specifically, it fixes #354054.

I don't know how you come to that conclusion. My observations:
- The certbot-dns- packages build fine on master right now.
- This PR has not made its way to master, yet.
- The packages fail to build on release-24.11.
- When I backport the changes *to those packages* to 24.11 - they still fail to build.

Nothing indicates that any of the changes here fix the build for those packages anywhere.
