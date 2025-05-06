From: "NotTheDr01ds" <NotTheDr01ds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: add system-clipboard to features
Date: Tue, 06 May 2025 01:33:41 +0000
Message-ID: <404387.c2852961260@nixpkgs.nixlore.dev>
In-Reply-To: <404387@nixpkgs.nixlore.dev>
References: <404387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404387#issuecomment-2852961260
X-GitHub-Login: NotTheDr01ds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that the Nushell maintainers have intentionally [disabled system clipboard support](https://www.nushell.sh/blog/2024-09-17-nushell_0_98_0.html#removing-support-for-the-system-clipboard-toc) in all official release binaries.  While it is still available as a build option, it is *not* the standard configuration. If this is enabled as the default for Nix, it would be the *only* package that does so that I'm aware of.

Note: I'm now one of the maintainers, but this decision was made before I joined the team.
