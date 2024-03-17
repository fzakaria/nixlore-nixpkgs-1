From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 17 Mar 2024 22:45:22 +0000
Message-ID: <296049.c2002643628@nixpkgs.nixlore.dev>
In-Reply-To: <296049@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#issuecomment-2002643628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tool [composer2nix](https://github.com/svanderburg/composer2nix) was used to some extent to generate some of the nix files for the php package.

Why not use buildComposerProject instead which involves less code gen?
