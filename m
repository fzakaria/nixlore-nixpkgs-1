From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Sat, 06 Sep 2025 07:11:02 +0000
Message-ID: <334680.c3261464830@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3261464830
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon i hope its okay that i rebased your commits. I'll look into the reasons, why this is still not merged yet.

- merge should implement v2 ? does it even need a v1 ?
- freeformType, should be named `wildcard` or similar, to prevent confusion. Maybe we could omit this feature in the first iteration.
- Some more test seem to be missing (see modules.sh)

Otherwise, i think this looks pretty good already.

I would love to help out where i can :+1:
