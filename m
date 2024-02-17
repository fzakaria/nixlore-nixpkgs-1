From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf_25: 25.2 -> 25.3
Date: Sat, 17 Feb 2024 10:48:56 +0000
Message-ID: <289224.c1949933710@nixpkgs.nixlore.dev>
In-Reply-To: <289224@nixpkgs.nixlore.dev>
References: <289224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289224#issuecomment-1949933710
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thank you for clarification, what is the merge plan for this ? merging this breaks `protobuf_25.tests`

I would encourage a merge of this PR as it doesn't bring any regression.
`protobuf_25.tests` are also broken on `master` for the same reason (i.e. `python3Packages.protobuf`'s tests fail).
