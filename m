From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flock: add mainProgram
Date: Fri, 05 Jan 2024 15:07:13 +0000
Message-ID: <278933.c1878821235@nixpkgs.nixlore.dev>
In-Reply-To: <278933@nixpkgs.nixlore.dev>
References: <278933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278933#issuecomment-1878821235
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a user overrides the pname, it would recursively change the repo to be fetched in fetchFromGitHub too

No, it would not.  What you say only happens when `pname` is reused through `finalAttrs`.
