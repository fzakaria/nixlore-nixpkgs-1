From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: fix aarch64 build failure
Date: Wed, 31 Jan 2024 15:32:28 +0000
Message-ID: <285280.c1919348083@nixpkgs.nixlore.dev>
In-Reply-To: <285280@nixpkgs.nixlore.dev>
References: <285280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285280#issuecomment-1919348083
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this test has been failing the last few PRs. I'm wondering if the generator isn't running quickly enough in the ofborg tests. I was trying to reproduce/fix, but got sidetracked by this problem.
