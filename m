From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flock: add mainProgram
Date: Fri, 05 Jan 2024 14:23:42 +0000
Message-ID: <278933.c1878761641@nixpkgs.nixlore.dev>
In-Reply-To: <278933@nixpkgs.nixlore.dev>
References: <278933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278933#issuecomment-1878761641
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, can you also update the `repo` argument in `fetchFromGitHub` to not use `pname`? Overriding `pname` will break the pull which shouldn't happen.
