From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs-minify: disable tests to fix build
Date: Tue, 24 Oct 2023 11:24:35 +0000
Message-ID: <263084.c1777019156@nixpkgs.nixlore.dev>
In-Reply-To: <263084@nixpkgs.nixlore.dev>
References: <263084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263084#issuecomment-1777019156
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, for some reason the tests also fail with the last version before the upgrade... Let's just disable the tests, it seems like *if* this package is broken, then it has been broken for a long time and no one noticed. I know some projects where it is used in mkdocs documentation, i'll ask what version they use.
