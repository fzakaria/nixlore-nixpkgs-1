From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix css issue with patch file
Date: Wed, 10 Jul 2024 08:44:48 +0000
Message-ID: <326040.r2168447181@nixpkgs.nixlore.dev>
In-Reply-To: <326040@nixpkgs.nixlore.dev>
References: <326040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326040#pullrequestreview-2168447181
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please the fix the patch file. To avoid issues with git, I recommend not pulling/rebasing/merging/"refreshing" your fork, but just checking out this branch with `git checkout fix-bruno-css-tabs`, changing the patch file, staging it with `git add pkgs/by-name/br/bruno/scroll-width-fix.patch`, modifying the previous commit with `git commit --amend`, then `git push --force`.
