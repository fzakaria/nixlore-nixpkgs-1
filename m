From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pueblo: 0.0.8 -> 0.0.9
Date: Fri, 08 Mar 2024 07:31:53 +0000
Message-ID: <294218.c1985188682@nixpkgs.nixlore.dev>
In-Reply-To: <294218@nixpkgs.nixlore.dev>
References: <294218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294218#issuecomment-1985188682
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python312Packages.crate` was due to a dependency that doesn't support Python 3.12 yet. I disabled it for `pythonAtLeast "3.12". Will merge when CI is green.
