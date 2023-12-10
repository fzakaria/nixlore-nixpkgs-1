From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 14:37:58 +0000
Message-ID: <273220.c1848982941@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1848982941
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding GitHub information as a required field is a reasonable step to take for maintainers. For better or worse, nixpkgs is hosted on GitHub. Insisting on an exception to allow for maintainers to not use the actively preferred platform puts increased effort on others in the project and requires those exceptions to be codified in supporting tooling.

As discussed, there are other avenues for contributing, but I would expect these to be the exception not the norm. I would not consider someone using one of these avenues to be a maintainer, as that comes with an additional level of responsibility. That responsibility includes being available to be notified directly through the platform and by automated tools. 

I don't wish to exclude anyone from contributing, but this is an open source project driven mostly by volunteers and we need to draw lines somewhere. In this case, since nixpkgs is a project hosted on GitHub then maintainers should be required to have a GitHub account linked.
