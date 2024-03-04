From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.2.2 -> 0.3.0
Date: Mon, 04 Mar 2024 15:29:07 +0000
Message-ID: <292359.c1976845877@nixpkgs.nixlore.dev>
In-Reply-To: <292359@nixpkgs.nixlore.dev>
References: <292359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292359#issuecomment-1976845877
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building python312Packages.xsdata fails on current master too as building its dependecy python312Packages.docformatter fails building because some of its tests fail. I have a patch which disables these tests for now and gets the two packages to build again. Should I include this here or make a seperate PR? @dotlambda
