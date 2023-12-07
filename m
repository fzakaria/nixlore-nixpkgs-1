From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs: Properly validate and merge nixpkgs config
Date: Thu, 07 Dec 2023 19:58:55 +0000
Message-ID: <272686.c1846021371@nixpkgs.nixlore.dev>
In-Reply-To: <272686@nixpkgs.nixlore.dev>
References: <272686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272686#issuecomment-1846021371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell would call that `Any`, which adds "or" monoid semantics to `Bool`. Just a mergeable bool type.
Let's keep something more recognizable in the name though.
`functionTo boolOr`?
`functionTo boolWithOr`?
`functionTo disjunction`?
`functionTo disjunctiveBool`?
`functionTo anyBool`?
