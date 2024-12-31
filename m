From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: init
Date: Tue, 31 Dec 2024 12:04:08 +0000
Message-ID: <368690.c2566392330@nixpkgs.nixlore.dev>
In-Reply-To: <368690@nixpkgs.nixlore.dev>
References: <368690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368690#issuecomment-2566392330
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @getchoo for working on this !

I implemented the "comparison" logic directly in `nixpkgs` (see `ci/eval/compare/`).
This is actually run by a GitHub action for each PR. Also, `nixpkgs-review` now tries to fetch those results to know the "rebuilds" (i.e. affected packages).
Why would you need to re-compute anything ?
