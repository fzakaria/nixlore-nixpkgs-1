From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: some more fixes and improvements
Date: Thu, 29 Feb 2024 18:44:04 +0000
Message-ID: <291655.c1971738851@nixpkgs.nixlore.dev>
In-Reply-To: <291655@nixpkgs.nixlore.dev>
References: <291655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291655#issuecomment-1971738851
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small thing but could you base your changes on the merge-base between master and staging rather than staging itself in the future?

That makes it a lot easier to review your changes as the commit of your PR does not necessitate building the stdenv. The review above took ~7h to build.

Further PRs can then usually be based on the previous PRs without issue.
