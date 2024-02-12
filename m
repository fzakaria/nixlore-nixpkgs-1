From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/stub-ld: init module"
Date: Mon, 12 Feb 2024 19:14:23 +0000
Message-ID: <287246.c1939373280@nixpkgs.nixlore.dev>
In-Reply-To: <287246@nixpkgs.nixlore.dev>
References: <287246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287246#issuecomment-1939373280
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has to be fixed one way or another. The error is hard to debug; I don't expect most users to be able to bisect their nixpkgs to find where the problem was introduced. I wouldn't be so adamant if it were a leaf module, but this is core to the OS. The issue has been standing for two months.

I pushed a partial revert to be more graceful with the change. If you have a fix, then I won't push for that revert.
