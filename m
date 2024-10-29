From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] forgejo: 7.0.9 -> 7.0.10
Date: Tue, 29 Oct 2024 11:56:52 +0000
Message-ID: <351932.c2444008575@nixpkgs.nixlore.dev>
In-Reply-To: <351932@nixpkgs.nixlore.dev>
References: <351932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351932#issuecomment-2444008575
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be a cherry-pick -x of the relevant commit from master. Doing so gives a link back to the original commit.

Should this still be done when the commit differs quite a bit from the original?
I mean this commit has the go bump which is required to build in 24.05, which has nothing to do with the original one
