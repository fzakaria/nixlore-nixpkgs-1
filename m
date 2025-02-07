From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Fri, 07 Feb 2025 05:06:20 +0000
Message-ID: <358638.c2641956971@nixpkgs.nixlore.dev>
In-Reply-To: <358638@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#issuecomment-2641956971
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto rebased, merge please. The PR works for us on linux-x86_64 and darwin-aarch64.
Currently in master:
- chromium doesn't work because playwright 1.48 doesn't support latest chromium
- python package is broken because it was updated to 1.49 while driver is at 1.48, I added skip bulk update flag to python package to prevent this in future.
