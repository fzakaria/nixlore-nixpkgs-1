From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: reformat nix code blocks using `nixfmt-rfc-style`
Date: Wed, 16 Apr 2025 23:31:16 +0000
Message-ID: <397142.c2811101910@nixpkgs.nixlore.dev>
In-Reply-To: <397142@nixpkgs.nixlore.dev>
References: <397142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397142#issuecomment-2811101910
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397142-to-release-24.11 origin/release-24.11
cd .worktree/backport-397142-to-release-24.11
git switch --create backport-397142-to-release-24.11
git cherry-pick -x 4d9f9647949702bbc3245eac7533c184be5b9011 58cdd4e315e3eec80ea70b2772bcd3694b0ca64f 5d979e79ce9bd8e26f3c31a0f8949d99020e16aa bcea0cf344ac5040a47a5bda4f4cec2ff3d164f6
```
