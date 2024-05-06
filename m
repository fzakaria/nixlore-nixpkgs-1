From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix local dependencies; help needed to add rquickshare
Date: Mon, 06 May 2024 13:47:25 +0000
Message-ID: <307840.c2096061499@nixpkgs.nixlore.dev>
In-Reply-To: <307840@nixpkgs.nixlore.dev>
References: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840#issuecomment-2096061499
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help!

> so we wouldn't be able to use the workspaces support that yarn2nix has.

is there some docs on that workspace support? so I might be able to edit upstream

> 1. Make a derivation for the core_libs package separately.

Done.

> 2. Use the pkgConfig property in mkYarnPackage to override the dependency to that derivation.

care to elaborate? I havent used that property yet, and i cannot see how that should be done.. , sorry
