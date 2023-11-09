From: "Lugarun" <Lugarun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-rf: 0.29.0 -> 0.29.1; fix build
Date: Thu, 09 Nov 2023 15:19:09 +0000
Message-ID: <266389.r1722796993@nixpkgs.nixlore.dev>
In-Reply-To: <266389@nixpkgs.nixlore.dev>
References: <266389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266389#pullrequestreview-1722796993
X-GitHub-Login: Lugarun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

##### Comments

I don't have access to a MacOS machine and so I can't confirm that the `test_calibration` test fails on darwin.

Otherwise, I can't find anything wrong with this!

Reviewed-by: Lugarun <Lugarun@users.noreply.github.com>
