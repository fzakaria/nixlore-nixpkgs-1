From: "andersstorhaug" <andersstorhaug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb coredumps on 24.05 calling into `cxx1112regex_traits`
Date: Tue, 06 Aug 2024 23:30:10 +0000
Message-ID: <319537.c2272333160@nixpkgs.nixlore.dev>
In-Reply-To: <319537@nixpkgs.nixlore.dev>
References: <319537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319537#issuecomment-2272333160
X-GitHub-Login: andersstorhaug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested locally against 7.1.62, with the same error.

[FoundationDB 7.3.43](https://github.com/alekseysidorov/foundationdb-nixpkgs/tree/main/pkgs/foundationdb) (pre-release, not my repo) does not appear to have this issue, if that helps.
