From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Tue, 22 Apr 2025 06:29:52 +0000
Message-ID: <400649.c2820202817@nixpkgs.nixlore.dev>
In-Reply-To: <400649@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#issuecomment-2820202817
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do still feel that this PR is ok though. Not being able to pass a string with a space at all needs to be solved, and adding a workaround flag like --add-flag seems to be the easiest and most uncontroversial way to do so, and makeShellWrapper has no need for such a flag due to it having an --add-flags that actually works as expected.
