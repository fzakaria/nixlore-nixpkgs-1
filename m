From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 11 Apr 2024 08:51:57 +0000
Message-ID: <303286.c2049228006@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2049228006
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the [Reproducible Builds initiative in NixOS](https://reproducible.nixos.org), I think we are in good shape: for us the only blockers should be issues that prevent reproduction of the minimal iso. While https://github.com/orgs/NixOS/projects/30 does list some of those, the jfsutils nondeterminism seems sporadic and the others have known workarounds or a PR ready (https://github.com/NixOS/nixpkgs/issues/303436).
