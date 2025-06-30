From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 30 Jun 2025 19:20:15 +0000
Message-ID: <421201.c3020428717@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3020428717
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That only works for packages with a low rebuild count.

Sure, but staging breakages eventually get thrown up by hydra. As far as the breakage argument goes though, I feel it's rather "caveat emptor" - the risk is with the depending package if they're going to use `overrideAttrs`.
