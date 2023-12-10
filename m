From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 18:20:26 +0000
Message-ID: <273220.c1849041078@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1849041078
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I contributed to different projects on Github, but none of them required to link the account in the way that this PR would require.

Contribution is not maintaining though, which is an important distinction. Many projects do not also have the scale and scope of nixpkgs, so while we can learn from them they likely don't match the policies we must implement.

One project that is coming to mind here is the Linux kernel. As spelled out in their maintainer documentation, a maintainer must subscribe to the appropriate mailing lists, must use an email that is for an individual, and must be active. https://docs.kernel.org/maintainer/feature-and-driver-maintainers.html An equivalent here would be if you wanted to be a kernel maintainer, but insisted on only providing a mailing address. Likely they would not allow you to maintain part of the kernel.

I'd argue this PR codifies what is already expected in practice, not fundamentally changes the expectations. If we must have an RFC to do this, the I would argue it should provide a much higher level of responsibility similar to what the kernel document linked above has. This should require *maintainers* to provide a minimum amount of information and registration with the platform where nixpkgs is hosted.

GitHub's reliability issues and practices are unfortunately beside the point here. I will decry centralization and proprietary platforms every day, but the fact is this is a project that by its nature is centralized. Git itself is decentralized, but for this project the changes must all flow through a single platform. Until someone actually puts in the effort to support a second or alternative platform, we are stuck with GitHub.
