From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yarn2nix-moretea is GPL-3.0 licensed, should be MIT
Date: Tue, 13 Aug 2024 08:56:54 +0000
Message-ID: <334267.c2285725039@nixpkgs.nixlore.dev>
In-Reply-To: <334267@nixpkgs.nixlore.dev>
References: <334267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334267#issuecomment-2285725039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yarn2nix can be easily misused and trigger IFD. I think too that in the long run we should replace it.

Maybe yarnBuildHook/yarnConfigHook from https://github.com/NixOS/nixpkgs/pull/318015 are already enough and the package can easily be migrated?
