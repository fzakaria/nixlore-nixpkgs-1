From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jupyter related packages updates 2024-01-20
Date: Tue, 23 Jan 2024 02:22:33 +0000
Message-ID: <282199.r1837751167@nixpkgs.nixlore.dev>
In-Reply-To: <282199@nixpkgs.nixlore.dev>
References: <282199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282199#pullrequestreview-1837751167
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like there are actual failures on Darwin, with packages like `jupyter` broken.

(Is there some way to know from `nixpkgs-review` output which packages were broken *before* the PR? I feel like being able to see that would make it much easier to review.)

BTW, we now know from #280539 that patch version updates can cause regressions in obscure parts of Jupyter that affect users. I'm not sure what we can do about this, since it seems to arise from the Jupyter team being insufficiently careful about semver constraints. I guess we could bump Jupyter stuff less frequently and/or apply some manual testing each time, as painful as that would be.
