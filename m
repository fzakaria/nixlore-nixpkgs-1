From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Fri, 06 Dec 2024 19:55:47 +0000
Message-ID: <362431.c2524050430@nixpkgs.nixlore.dev>
In-Reply-To: <362431@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#issuecomment-2524050430
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If possible I'd prefer to combine this with the marking of the nuget packages as insecure, because preferably they should be insecure as well.

Otherwise people might be under the impression they aren't using something potentially insecure.
