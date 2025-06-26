From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nexusmods-app-unfree
Date: Thu, 26 Jun 2025 11:30:10 +0000
Message-ID: <420121.c3008159241@nixpkgs.nixlore.dev>
In-Reply-To: <420121@nixpkgs.nixlore.dev>
References: <420121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420121#issuecomment-3008159241
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this locally on latest master, so there must be some non-determinism going on...

Checking out the specific revision this hydra job failed on (bff650412cc35886110bed88287f6fa6ccb65cf6), I am still able to build the package locally 😖 .

Interestingly the hydra logs don't show any obvious errors either; e.g. all test cases were successful, then the logs just abruptly end...
