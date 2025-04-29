From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 29 Apr 2025 11:35:25 +0000
Message-ID: <306767.c2838480980@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2838480980
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @keenanweaver ! This PR is so old that the revision it was based on was too out of date with how the `libGL` dependency is now needed.

I incorporated your suggestions, updated again to the latest upstream commit and rebased the whole PR on the latest commit from `nixos-unstable` so that it is easy to build this PR.
