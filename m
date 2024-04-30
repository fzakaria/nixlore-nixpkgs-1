From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coder: add kylecarbs to maintainers
Date: Tue, 30 Apr 2024 01:04:00 +0000
Message-ID: <307867.c2084028330@nixpkgs.nixlore.dev>
In-Reply-To: <307867@nixpkgs.nixlore.dev>
References: <307867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307867#issuecomment-2084028330
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make the commits separate.
The commit that adds you as maintainer should be a separate commit.
The commit that syncs meta.maintainers of nixos module to package should be a separate commit too.
Notice, if we tie these things together, we can't do a revert, just like we just did with the failed upgraded.
Also, when you decide to no longer be a maintainer, the improvements to the nixos module shouldn't be reverted. etc
