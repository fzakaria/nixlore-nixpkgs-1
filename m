From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium(browser): init at 130.0.6723.174
Date: Sun, 02 Mar 2025 13:39:56 +0000
Message-ID: <386370.c2692738914@nixpkgs.nixlore.dev>
In-Reply-To: <386370@nixpkgs.nixlore.dev>
References: <386370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386370#issuecomment-2692738914
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the developer for thorium acknowledges this risk, mentioning that while he's never been hacked, zero-day vulnerabilities patched in newer Chromium versions could remain unpatched in Thorium
and for your opinion on
> we won't expose nixpkgs users to this.

for unsecure package's nix already has explicit meta declaration for insecure packages by `meta.insecure=true;`, this makes sure if user wants to install insecure package or not explicitly in config/environment declaration, and there are many packages which has this insecure declaration - also this browser is already a niche browser majority people won't be using this, do you think that caring more about security vulnerability for such good project makes sense? even if package managers like AUR has it.
