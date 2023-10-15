From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Sun, 15 Oct 2023 13:42:25 +0000
Message-ID: <261137.c1763393692@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1763393692
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran your tool on a parallel branch then pointed that PR to that branch.

The tool ran successfully and added integrity and resolved without issues but the same error still happens on build.

I started the hashing from scratch commenting all out and letting nix show the right one then set and run again until everything was fetched.

I submit these changes to the linked PR with the exact commit I used in my fork. Not much idea about what to try next.
