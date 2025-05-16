From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Fri, 16 May 2025 19:05:53 +0000
Message-ID: <317900.c2887480585@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2887480585
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samestep the state is as it currently sits in the PR. Feel free to take over! I think it's certainly doable to fix the issues. I simply no longer needed this package for my particular use-case and then other time pressures took priority. i.e., I won't have a chance to make progress on this for the foreseeable future.

And yes I think the issue about ./result/bin/julia being killed is simply due to code signing. I have seen the same issue with installing with `juliaup install pr{number}` since those aren't signed. I think I fixed it with `codesign --force --sign` on mac
