From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firebase-tools
Date: Fri, 03 Jan 2025 11:51:24 +0000
Message-ID: <369813.c2569107199@nixpkgs.nixlore.dev>
In-Reply-To: <369813@nixpkgs.nixlore.dev>
References: <369813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369813#issuecomment-2569107199
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if I am missing something, but I fixed the issue by running `npm update nan` which bumped the version of `nan` in the lockfile to a version that supports `nodejs_22`.

Also I tried `fetchpatch`-ing the upstream PR, but it did not seem to fix it (I don't know why)
