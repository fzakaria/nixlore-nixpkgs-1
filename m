From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking bug for code-cursor 0.45.14 -> current
Date: Tue, 25 Mar 2025 18:14:22 +0000
Message-ID: <392555.c2752143007@nixpkgs.nixlore.dev>
In-Reply-To: <392555@nixpkgs.nixlore.dev>
References: <392555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392555#issuecomment-2752143007
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will you do something for the beta versions? Maybe there might be people who want to try it.

I can't, because:

1. They're changing too quickly. It takes a few days between a PR getting approved and appearing in nixpkgs. By the time it appears, you'll be getting an older version with known bugs.
2. We need four builds on the same version to update: linux (x86-64 and arm64) and MacOS (x86-64 and arm64). The Cursor team takes a few days to release all four; the versions are not going to match up on the fast-moving rolling release.
3. If something changes in the packaging, it takes time to find and fix. This is not my paid job so I am unable to keep up with that speed of changes.
