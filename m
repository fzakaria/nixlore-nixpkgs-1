From: "jshort" <jshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternal-terminal: 6.2.4 -> 6.2.8
Date: Tue, 07 May 2024 16:46:25 +0000
Message-ID: <308918.c2098886520@nixpkgs.nixlore.dev>
In-Reply-To: <308918@nixpkgs.nixlore.dev>
References: <308918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308918#issuecomment-2098886520
X-GitHub-Login: jshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase on master to kick of CI jobs as the aarch64-darwin job seemed stuck.

EDIT: Seems this is a known issue (aarch64-darwin jobs never completing or timing out). I did all my testing on aarch64-darwin and the 3 other permutations of OS/platform were successful so I think it is reasonable to merge.
