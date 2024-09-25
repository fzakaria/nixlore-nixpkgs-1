From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Wed, 25 Sep 2024 19:59:00 +0000
Message-ID: <343383.c2375138323@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2375138323
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@humemm playwright and playwright-python developed by microsoft, minor version updates for them usually released within days, so there's no reason to have two sets of playwright drivers and browsers.

> As I pointed out playwright introduced some pretty significant regressions in 1.47.0 that were addressed in 1.47.2. 

I already said that we can relax dependency of python module and upgrade playwright to latest patch version, which is 1.47.2.
