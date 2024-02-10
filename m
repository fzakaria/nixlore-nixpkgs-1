From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Sat, 10 Feb 2024 19:16:39 +0000
Message-ID: <276695.c1937099874@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-1937099874
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it is relevant @katexochen, but there may need to also document this change in the package for previous users in the manual for 24.05, as this change could break some existing behavior if by default the CLI is installed with `immutableConfig = true`, what do you think regarding this ?  
> [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
 (Package updates) Added a release notes entry if the change is major or breaking
