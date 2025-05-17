From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.6.1 -> 5.6.2
Date: Sat, 17 May 2025 18:52:49 +0000
Message-ID: <407518.c2888536909@nixpkgs.nixlore.dev>
In-Reply-To: <407518@nixpkgs.nixlore.dev>
References: <407518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407518#issuecomment-2888536909
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since hydra also utilizes boxes with `sandbox = false` I would just leave it as is.
> 
> It does? But I doubt it gives the build process network access.

I'm not 100% sure but at least some of our darwin build boxes seem to do so: https://hydra.nixos.org/build/297386940
