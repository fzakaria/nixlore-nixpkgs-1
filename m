From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Sun, 22 Sep 2024 19:05:57 +0000
Message-ID: <343383.c2366919690@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2366919690
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See a https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1584700163_ regarding wrong names for packages, would be great to address this before next release


https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2044795462 might be a more precise link

Fully agree. I would prefer a brutal "playwright" -> playwright-test renaming with a nentry in 24.11 release notes but the sensible way might be instead to, over one release, have playwright still pointing at plawyright-test with a warning "in 25.04, this attribute will refer to 'playwright' and not the python package anymore". And in 25.05 we do the switch. I am not sure "playwright" has many consumers so it could be fine . This kind of question is why we have a release coordinator I guess :D @RossComputerGuy
