From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] folly: 2023.02.27.00 -> 2024.01.22.00, bump rest of ecosystem to 2024.01.22.00
Date: Thu, 01 Feb 2024 15:30:50 +0000
Message-ID: <285345.c1921597585@nixpkgs.nixlore.dev>
In-Reply-To: <285345@nixpkgs.nixlore.dev>
References: <285345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285345#issuecomment-1921597585
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- buck
- python311Packages.pywatchman
- python311Packages.pywatchman.dist
- python312Packages.pywatchman
- python312Packages.pywatchman.dist
- rs-git-fsmonitor
- watchman

  8 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- folly.dev
- mvfst
- wangle
