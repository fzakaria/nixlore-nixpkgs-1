From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.BioExtAlign: bug fix and add test
Date: Wed, 12 Feb 2025 22:24:45 +0000
Message-ID: <380488.c2654974379@nixpkgs.nixlore.dev>
In-Reply-To: <380488@nixpkgs.nixlore.dev>
References: <380488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380488#issuecomment-2654974379
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks ! I see it's the same error before the latest fix. Did you build it with [1f1570f](https://github.com/NixOS/nixpkgs/pull/380488/commits/1f1570f47a4f612e786eb157983966a371022262) ?

Yes, I have just checked out this commit and built `perl538Packages.BioBigFile`.
It fails with `cp: cannot stat '../lib/x86_64/jkOwnLib.a': No such file or directory`.
