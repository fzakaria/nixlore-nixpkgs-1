From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pathlib-abc: 0.1.1 -> 0.2.0
Date: Thu, 28 Mar 2024 17:04:26 +0000
Message-ID: <299290.c2025704143@nixpkgs.nixlore.dev>
In-Reply-To: <299290@nixpkgs.nixlore.dev>
References: <299290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299290#issuecomment-2025704143
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this look good, when it regresses up to 28 packages?

And how many of them are new? `spacy` is consuming `pathy` which got broken and and `spacy` is already notoriously broken.

- https://hydra.nixos.org/eval/1805225?filter=textacy&compare=1805217&full=
- https://hydra.nixos.org/eval/1805225?filter=spacy&compare=1805217&full=
- https://hydra.nixos.org/eval/1805225?filter=fastai&compare=1805217&full=

Also, see https://github.com/NixOS/nixpkgs/pull/299791#issuecomment-2025670910 for the difference if `pathlib-abc` will be reverted. According to `nix-review` not that many after all.
