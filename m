From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quickgui
Date: Tue, 07 Jan 2025 18:25:29 +0000
Message-ID: <341893.c2575962507@nixpkgs.nixlore.dev>
In-Reply-To: <341893@nixpkgs.nixlore.dev>
References: <341893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341893#issuecomment-2575962507
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [quickemu-project/quickgui#242](https://github.com/quickemu-project/quickgui/pull/242) will fix this upstream and then we can bump.

Looks like it's merged now, is anything still blocking a fix? I've also encountered this: `quickgui> [        ] [   +4 ms] Failed obtaining PRETTY_NAME for Linux: PathNotFoundException: Cannot open file, path = '/usr/lib/os-release' (OS Error: No such file or directory, errno = 2)`
