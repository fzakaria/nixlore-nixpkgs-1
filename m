From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Thu, 12 Dec 2024 05:08:58 +0000
Message-ID: <362278.r2497612613@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#pullrequestreview-2497612613
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm happy with this either with or without the treewide. My _preference_ would be to keep the treewide.

I don't think reviewing every single migrated lockfile in detail is _too_ important here, as it's clear the same input data is being used to generate the lockfiles. I think the migration can be trusted so long as a few lockfiles are spot-checked and all affected packages build ok (or, even better, have identical outputs to before this PR).

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
