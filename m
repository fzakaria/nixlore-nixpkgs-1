From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-XT: 1.2.3 -> 1.3.1
Date: Tue, 05 Mar 2024 18:32:08 +0000
Message-ID: <286967.c1979400485@nixpkgs.nixlore.dev>
In-Reply-To: <286967@nixpkgs.nixlore.dev>
References: <286967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286967#issuecomment-1979400485
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we fetch the sources with leaveDotGit = true and add gitMinimal to nativeBuildInputs, then the version would be 1.3.fetchgit.4b53827. If we also override the local branch name with branchName = "release-xt/${version}";, then the version becomes 1.3.1.4b53827
> Alternatively we can generate VERSION_GIT_INFO for cmake/versiontools.cmake like this:

@magnetophon you should have used the other option (or at least do not use git to get the version of the commit).

But I’m confused, shouldn’t this be cached by hydra anyway?
