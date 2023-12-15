From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeNugetSource: do not substitute and build local, fix meta.description being overwritten, misc cleanup
Date: Fri, 15 Dec 2023 01:44:42 +0000
Message-ID: <272505.c1857138158@nixpkgs.nixlore.dev>
In-Reply-To: <272505@nixpkgs.nixlore.dev>
References: <272505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272505#issuecomment-1857138158
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada is there a particular reason why you didn't use a merge-commit (looks like rebase and merge to me)?
This unnecessarily broke @SuperSandro2000 commit signature on those commits.

And our contributing guidelines state, we should keep those signatures intact, whenever possible.

(It also has some other downsides, like making cherry-picking slightly more difficult when copying the commit hash from the original PR.)
