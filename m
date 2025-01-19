From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sun, 19 Jan 2025 20:04:53 +0000
Message-ID: <296769.c2601002926@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2601002926
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> plan for splicing?

Nothing special for now. `mkPackage` inherits the `callPackage` behavior, so that works as it did before.
You can see it in operation with the `hello` package, and I've confirmed that a cross build of it works as expected.
`mkPackage` could be a good place to implement changes to splicing or cross compilation more generally, but I wouldn't expand the scope to encompass all of https://github.com/NixOS/nixpkgs/issues/273815 in one PR.
