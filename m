From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Mon, 26 Aug 2024 02:46:56 +0000
Message-ID: <317927.c2309195154@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-2309195154
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best solution would probably be to have both hooks and a builder function that uses them -- [`buildNpmPackage`](https://github.com/NixOS/nixpkgs/tree/aabb78cb7ade02af5b8d4b07b534531972a91c0f/pkgs/build-support/node/build-npm-package) does this for example
