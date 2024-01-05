From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Fri, 05 Jan 2024 14:17:54 +0000
Message-ID: <278925.c1878753952@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-1878753952
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should:
- make reviewers and contributors aware that `trivialBuild` has some issues and its usage is discouraged
- replace existing `trivialBuild` in [manual-packages](https://github.com/NixOS/nixpkgs/tree/efc960b6d6a6498c23868f4ba59fcb8bb51c9861/pkgs/applications/editors/emacs/elisp-packages/manual-packages) with `melpaBuild` or `elpaBuild`
