From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: Fix QTile restart environment
Date: Fri, 31 May 2024 14:59:28 +0000
Message-ID: <299843.c2142451619@nixpkgs.nixlore.dev>
In-Reply-To: <299843@nixpkgs.nixlore.dev>
References: <299843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299843#issuecomment-2142451619
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can probably take a look at the test in the weekend.
Also, like I mentioned, I'm trying to make the qtile package provide proper desktop session files (for login managers), but this probably requires changes to the wrapping, potentially making work on this PR obsolete (in the best case) or incompatible.
