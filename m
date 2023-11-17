From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 14:30:33 +0000
Message-ID: <267640.c1816533219@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1816533219
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> well, the tests pass and some people have tested linux_testing on their machines already, plus the patches were always intended to land into mainline some day, so I'm not sure what else there is to do

Well, tests do pass, but I don't think we have a test that tests the migration from the old kernel to the new kernel? If so, please can you write one?
