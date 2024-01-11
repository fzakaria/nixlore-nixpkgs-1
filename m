From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Thu, 11 Jan 2024 14:58:54 +0000
Message-ID: <275195.c1887362103@nixpkgs.nixlore.dev>
In-Reply-To: <275195@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#issuecomment-1887362103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix `plotnine`, `bsuite` and `rlax` in [another PR] but I still decided to exclude the `torchrl` tests involving the ALE environments. Hence, no need for packaging `shimmy`.

The test suit is already massive (takes 12 minutes in parallel on a 48 threads xeon) so I am still pretty sure that the package is working fine.
