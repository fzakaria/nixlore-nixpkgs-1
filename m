From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addNugetDeps.fetch-deps: remove `set -u`
Date: Thu, 19 Dec 2024 17:48:59 +0000
Message-ID: <366556.c2555384555@nixpkgs.nixlore.dev>
In-Reply-To: <366556@nixpkgs.nixlore.dev>
References: <366556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366556#issuecomment-2555384555
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After the staging PR gets into master, we could add back `-u` and `-o pipefail` after `genericBuild`. But considering how small this script is we may just leave it like that.

Yeah, I don't have any real need to add it back honestly. I put it in there in the first place as it's usually a good practice to have, but if we'll have to end up fixing a bunch of other scripts to make this work then I'd rather not.
