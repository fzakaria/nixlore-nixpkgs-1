From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Fri, 29 Mar 2024 23:56:44 +0000
Message-ID: <299648.r1969686706@nixpkgs.nixlore.dev>
In-Reply-To: <299648@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#pullrequestreview-1969686706
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

welcome to nixpkgs!

i think this is fine without anything `pkexec`-related, automatic startup should be handled in a future nixos module, if desired.

there's a few stylistic issues, and i'm not sure about the preBuild hook, but it looks pretty good other than that.
