From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.11] dotnet: migrate nuget lockfiles to JSON
Date: Wed, 18 Dec 2024 19:59:27 +0000
Message-ID: <366269.c2552161094@nixpkgs.nixlore.dev>
In-Reply-To: <366269@nixpkgs.nixlore.dev>
References: <366269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366269#issuecomment-2552161094
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've removed all conflicting packages from the treewide commit.

Would it be reasonable to re-generate json lockfiles for those packages too, and amend the treewide commit?

> ✅ 3 packages built:

Had me worried there was an eval difference, but of course it is the infrastructure packages that are actually _supposed_ to be different.
