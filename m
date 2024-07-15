From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README: Adjust version digit requirement from must to should
Date: Mon, 15 Jul 2024 00:11:46 +0000
Message-ID: <327160.c2227531742@nixpkgs.nixlore.dev>
In-Reply-To: <327160@nixpkgs.nixlore.dev>
References: <327160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327160#issuecomment-2227531742
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One massive example: nixpkgs-update / r-ryantm does a version comparison between old and new, if the version isn't increasing it won't send a PR.

And the noncompliant packages should be fixed.

Finally, there's no upside that I can see here; if we allow letters and so on, all we get in return is more confusing versioning for end users that have little idea if they are on a recent version or not.
