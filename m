From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Mon, 10 Feb 2025 00:30:11 +0000
Message-ID: <380249.c2646685579@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2646685579
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've manage to fix the breakage when rebasing over master by pinning `prisma-engines`. Should be ready :)

I have also finished a NixOS module that I'll push in a sec after I finalize some testing.

EDIT: I'll keep the fixup commits for now so that changes can be easily tracked. I'll squash them when an approving review is given.
