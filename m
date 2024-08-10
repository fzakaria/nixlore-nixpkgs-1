From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus cannot create new instances
Date: Sat, 10 Aug 2024 17:45:44 +0000
Message-ID: <333293.c2282223852@nixpkgs.nixlore.dev>
In-Reply-To: <333293@nixpkgs.nixlore.dev>
References: <333293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333293#issuecomment-2282223852
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea of what might be causing this: I’m running from a disk that was installed to from a different computer. I wiped `/nix` and `/etc` and re-installed with appropriate hardware configuration, but I reset `stateVersion` thinking it’d be fine since I wiped `/etc`. Maybe that’s related?
