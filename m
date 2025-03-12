From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Wed, 12 Mar 2025 12:46:17 +0000
Message-ID: <388272.c2717772608@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#issuecomment-2717772608
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not find a reference to cite, however there are many "build from source"-type issues tracked here.

Building from source has several benefits:

- could run tests (disabled for this package, not sure why)
- consistency in used toolchain across all packages (though not as relevant for leaf packages)
- linking against our (potentially newer) versions of system libraries

Perhaps most important is that you could run the source build on your own infrastructure, instead of trusting all upstream build infrastructure.
