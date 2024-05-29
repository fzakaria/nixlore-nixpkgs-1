From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gitea: 1.21.11 -> 1.22.0
Date: Wed, 29 May 2024 23:14:16 +0000
Message-ID: <315512.c2138402056@nixpkgs.nixlore.dev>
In-Reply-To: <315512@nixpkgs.nixlore.dev>
References: <315512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315512#issuecomment-2138402056
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 (apologies for a long answer below)

I've been trying to introduce an LTS into the Gitea project for some time now, and am even personally funding work to make it easier to have one. My hope was to have 1.22 be the first one. Sadly as the project is growing (in 2023 we 4x the number of PRs merged per month vs the year prior), having an LTS would (at minimum) double the amount of work required of the project and its maintainers. Even if the effort that was done for the company's support edition was copied over to the project itself, the project's strict guidelines require a minimum number of reviewers, and it'd result in a large number of open/unreviewed PRs and a lot of extra notifications for all of the maintainers. With all that said, 1.22 won't be an LTS. While I really want an LTS for the project, and am still working towards making one be easier, I'm unsure how to introduce one without it negatively affecting the project as a whole. I'd be appreciative of anyone's suggestions on how to have one without requiring additional effort on the maintainers, relaxing contribution guidelines (as these are in place to ensure a proper QA process), or incentivizing maintainers to rubber stamp their approval.
