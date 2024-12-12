From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Thu, 12 Dec 2024 15:37:11 +0000
Message-ID: <362431.c2539308742@nixpkgs.nixlore.dev>
In-Reply-To: <362431@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#issuecomment-2539308742
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, whether we like it or not, those are unsupported and possibly vulnerable. If we marked the SDK and runtime as vulnerable, all of its packages should be vulnerable as well. And since the EOL of .NET 6 and 7 got backported, this marking as vulnerable should as well.

@GGG-KILLER now that the packages are marked insecure, this should be okay.

I verified that `naps2` remains insecure with this change.
