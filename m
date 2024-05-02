From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.librosa: 0.10.1 -> 0.10.2
Date: Thu, 02 May 2024 13:19:35 +0000
Message-ID: <308525.c2090483676@nixpkgs.nixlore.dev>
In-Reply-To: <308525@nixpkgs.nixlore.dev>
References: <308525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308525#issuecomment-2090483676
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to backport that PR?

I wanted to do that but the PR contains 47 commits. Usually, we don't use `fetchpatch` with the PR's URL as the commits can change.
However, manually importing that many commits would be painful...
Not sure if there is a good solution.
