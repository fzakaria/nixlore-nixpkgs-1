From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ghostscript: init at 0.7
Date: Sat, 26 Apr 2025 21:17:10 +0000
Message-ID: <401502.c2832624592@nixpkgs.nixlore.dev>
In-Reply-To: <401502@nixpkgs.nixlore.dev>
References: <401502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401502#issuecomment-2832624592
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say it is best to just reference `pkgs.ghostscript` where needed inside the package.
