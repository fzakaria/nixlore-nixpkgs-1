From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] albert: 0.24.1 -> 0.25.0
Date: Wed, 07 Aug 2024 17:10:57 +0000
Message-ID: <333032.c2273938924@nixpkgs.nixlore.dev>
In-Reply-To: <333032@nixpkgs.nixlore.dev>
References: <333032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333032#issuecomment-2273938924
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased because there was some conflict with the description and I changed the version to to 0.24.1 because it's the current stable, while the PR we're backporting is from 0.24.3.

The CI says is's not a hard fail, so is this fine or should I cherry-pick all the preceding commits as well?
