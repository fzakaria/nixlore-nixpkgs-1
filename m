From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rocmPackages_[56].miopen` tests fail to build, `rocmPackages_6.miopen` is broken
Date: Fri, 29 Mar 2024 20:52:41 +0000
Message-ID: <299156.c2027725642@nixpkgs.nixlore.dev>
In-Reply-To: <299156@nixpkgs.nixlore.dev>
References: <299156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299156#issuecomment-2027725642
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've sent a PR addressing the test build issue. 

For the LLVM issue with miopen 6.0.2, I'm basically out of ideas but https://github.com/dwf/nixpkgs/tree/miopen_wip contains some attempts throwing stuff at the wall, in case someone else wants to take a run at it.
