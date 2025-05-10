From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 3.4.3 -> 3.4.4
Date: Sat, 10 May 2025 23:25:01 +0000
Message-ID: <403198.c2869216067@nixpkgs.nixlore.dev>
In-Reply-To: <403198@nixpkgs.nixlore.dev>
References: <403198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403198#issuecomment-2869216067
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

We usually follow a commit title convention in the form of `<package>: <description>` which allows our CI to detect which packages to try and build, as per the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). We typically also prefer force-pushed changes with a clean atomic history rather than a bunch of added review-fixup commits. I can in this case squash-merge-rename your PR, so it's fine this time, but please be follow of our [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) going forward. :)
