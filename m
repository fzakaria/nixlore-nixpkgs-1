From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: actually run go tests
Date: Tue, 18 Jun 2024 16:33:25 +0000
Message-ID: <320085.c2176522353@nixpkgs.nixlore.dev>
In-Reply-To: <320085@nixpkgs.nixlore.dev>
References: <320085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320085#issuecomment-2176522353
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opinions on how to proceed?

Given this has been merged and backported upstream, we could wait with this PR here until `7.0.5` is released.
We could also add that patch to nixpkgs temporarily, or add `TestAddRecursiveExclude` to `skippedTests`.
