From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 06 Mar 2024 19:00:34 +0000
Message-ID: <293498.c1981579903@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-1981579903
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love the idea of having a unified way to package binaries for MacOS.

Regarding the treewide change,
1. `hello: refactor to use darwin.installBinaryPackage` would be easier to read comparing to `treewide: refactor to use darwin.installBinaryPackage (hello)`.
2. It would make this PR easier to review if we change only some packages for demonstration and testing purpose, and split others into subsequent PRs.
