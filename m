From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.mealie: Unstable mealie fails to start up with alembic path missing
Date: Fri, 28 Feb 2025 09:01:57 +0000
Message-ID: <385271.c2690097098@nixpkgs.nixlore.dev>
In-Reply-To: <385271@nixpkgs.nixlore.dev>
References: <385271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385271#issuecomment-2690097098
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brumik The problem is that you are trying to run the unstable package with the nixos module from 24.05, which is deprecated btw.

This is the line that causes the problem.
https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/web-apps/mealie.nix#L67

@litchipi I'm sorry for merging the update before you approved it.
