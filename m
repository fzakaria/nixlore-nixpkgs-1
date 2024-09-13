From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] cntb: 1.4.8 -> 1.4.12
Date: Fri, 13 Sep 2024 19:17:44 +0000
Message-ID: <341455.c2349999554@nixpkgs.nixlore.dev>
In-Reply-To: <341455@nixpkgs.nixlore.dev>
References: <341455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341455#issuecomment-2349999554
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know what it is, there are two files with the same name but different case, [here the upstream issue](https://github.com/contabo/cntb/issues/34) that was fixed but apparently now has been re-introduced.
As a workaround I removed the entire `docs`, but then I removed the workaround in [this PR](https://github.com/NixOS/nixpkgs/pull/291808).

Question: hasn't ofborg built the derivation also for `darwin_x86_64` in #341386? Because if the problem is present here it means that it also present on `master`.

Meanwhile I added a comment in the upstream issue, tomorrow I will open another PR (with the backport tag) re-implementing the workaround. Meanwhile I close this.
