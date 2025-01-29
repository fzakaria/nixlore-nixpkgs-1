From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aeron and aeron-cpp to latest
Date: Wed, 29 Jan 2025 20:56:23 +0000
Message-ID: <374826.c2622831748@nixpkgs.nixlore.dev>
In-Reply-To: <374826@nixpkgs.nixlore.dev>
References: <374826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374826#issuecomment-2622831748
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

issue: the commit history does not adhere to the [commit conventions outlined in the CONTRIBUTING.md file](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
Consider squashing your commits. Related issue to this:
This PR is at least two separate things into one. An update is one thing and it also has a specific commit convention for easy parsing and reviewing, outlined [in the pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions), and the switch to ninja and the configurability on jdk17 can be one or two different PRs

I'm unfamiliar with the project and the build environment so I can't properly review this, but I hope to steer you into a good commit or two :)
