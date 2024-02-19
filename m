From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate failing PR check (check-by-name)
Date: Mon, 19 Feb 2024 21:32:05 +0000
Message-ID: <289649.c1953181375@nixpkgs.nixlore.dev>
In-Reply-To: <289649@nixpkgs.nixlore.dev>
References: <289649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289649#issuecomment-1953181375
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah changing it to a non-`pkgs.callPackage` still requires moving out of `pkgs/by-name`, irrelevant of the base branch.
