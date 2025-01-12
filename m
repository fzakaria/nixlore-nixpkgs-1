From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 12 Jan 2025 12:56:54 +0000
Message-ID: <306767.c2585723872@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2585723872
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated the expression with the latest upstream version.
The major changes are that it now builds with cmake and supports 64bit!

For now I'm pushing here so that people interested can easily find the code.
No need to review the changes as the PR is blocked anyway.
I wanted to move it back to draft status but I think it's blocked too.

FYI, I'll wait a few more months and see if the other decompilation projects have been removed from nixpkgs. If not, I'll ask the maintainers to reevaluate this package's inclusion.
