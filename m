From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Wed, 18 Dec 2024 00:16:54 +0000
Message-ID: <362278.r2510457082@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#pullrequestreview-2510457082
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This all looks good.  I added the backport label even though it's almost certainly going to fail the automatic backport.  I'm sure some of the treewide changes will backport, but we'll have to do a pass on the rest.

Reviewed-by: corngood <corngood@users.noreply.github.com>
