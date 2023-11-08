From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odin: dev-2023-08 -> dev-2023-11
Date: Wed, 08 Nov 2023 16:02:20 +0000
Message-ID: <266265.c1802193114@nixpkgs.nixlore.dev>
In-Reply-To: <266265@nixpkgs.nixlore.dev>
References: <266265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266265#issuecomment-1802193114
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please fix your commits.
> > Each package bump should go to a different commit. Also, the commit messages of each commit should follow our [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
> 
> ols should be updated simultaneously as it is updated in tandem with the odin compiler, that's why i put the two files changes in the same commit, in the last version of Odin Sandro accepted a PR like mine (#242632), but do you want me to change it anyway? no problem too

Even in those cases it is better to have separate commits because this ensures that OfBorg will build both packages.
