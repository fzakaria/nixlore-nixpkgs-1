From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.11] dotnet: migrate nuget lockfiles to JSON
Date: Thu, 19 Dec 2024 11:37:54 +0000
Message-ID: <366269.c2553491720@nixpkgs.nixlore.dev>
In-Reply-To: <366269@nixpkgs.nixlore.dev>
References: <366269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366269#issuecomment-2553491720
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If possible I think it'd be better to migrate all lockfiles to JSON to make it easier on people who want to backport changes after our treewide on master.

If you'd like I could do that on another PR since I don't have write perms to your branch.
