From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libajantv2:_16.2-bugfix5_=E2=86=92_17.0.1?=
Date: Sat, 16 Mar 2024 18:40:35 +0000
Message-ID: <296191.c2002083036@nixpkgs.nixlore.dev>
In-Reply-To: <296191@nixpkgs.nixlore.dev>
References: <296191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296191#issuecomment-2002083036
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM I don't believe Nix has a meaningful deprecation policy to follow for this kind of situation. It seems like maybe a comment on the `libajantv2` derivation would be useful explaining why the package shouldn't currently be updated, with some links to upstream dependents for reference. If you do that, feel free to ping me on that PR for review/merging.
