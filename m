From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sun, 28 Jul 2024 16:27:42 +0000
Message-ID: <330303.c2254572979@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2254572979
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would usually refactor (and/or reformat) before significant changes to add platform support, to avoid doing work just to redo it, so to speak. (Rule of thumb: If there are a ton of lines in your commit diffs that don’t show up in the final PR diff, you’ve probably wasted time and not really made it any easier on reviewers.)

But otherwise, agreed with @afh.
