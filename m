From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 isn't defining pinentry package with mkDefault
Date: Sun, 17 Mar 2024 07:48:46 +0000
Message-ID: <296390.c2002349435@nixpkgs.nixlore.dev>
In-Reply-To: <296390@nixpkgs.nixlore.dev>
References: <296390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296390#issuecomment-2002349435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When enabling plasma6, can't use programs.gnupg.agent.pinentryPackage

That isn't true, you can just use lib.mkForce to overwrite the package.
