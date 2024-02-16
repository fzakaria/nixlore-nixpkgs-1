From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Fri, 16 Feb 2024 02:31:02 +0000
Message-ID: <289152.r1884202615@nixpkgs.nixlore.dev>
In-Reply-To: <289152@nixpkgs.nixlore.dev>
References: <289152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289152#pullrequestreview-1884202615
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi and welcome to nixpkgs :)

Please make sure you have read the https://github.com/NixOS/nixpkgs/blob/4a72b618e4601c1ef209bd326a86ef30c74b8d81/CONTRIBUTING.md and follow the link at `pkgs` from the overview -> https://github.com/NixOS/nixpkgs/blob/4a72b618e4601c1ef209bd326a86ef30c74b8d81/pkgs/README.md

I left a few suggestions.

You will also have to rebase and retitle your commits, so you only have two commits in total and comply with our commit message laid out in https://github.com/NixOS/nixpkgs/blob/4a72b618e4601c1ef209bd326a86ef30c74b8d81/pkgs/README.md#commit-conventions.

1. `maintainers: add ironicbadger`, which only contains the change to `maintainers/maintainer-list.nix` you've made
2. `figurine: init at 1.3.0` for the package definition

I'll mark this PR as draft for now.
This is so if your force-push after the rebase goes sideways (happens from time to time), you don't accidentally ping a lot of maintainers (due to GitHub's CODEOWNERS feature).

If you are done and your change preview back on GitHub looks good (e.g. only your two commits, not 5000+ commits/files), feel free to mark this PR as ready again.

If you have any further questions or need help, feel free to ask :)
