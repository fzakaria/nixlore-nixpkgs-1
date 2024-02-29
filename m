From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pyp and python311Packages.pyp
Date: Thu, 29 Feb 2024 10:23:46 +0000
Message-ID: <286964.c1970832912@nixpkgs.nixlore.dev>
In-Reply-To: <286964@nixpkgs.nixlore.dev>
References: <286964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286964#issuecomment-1970832912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- this is about to hit 23.11 as well with PR #291328
- it's _probably_ triggered by patch-level updates to python3
- all platforms are affected: https://hydra.nixos.org/eval/1803593?filter=pyp.#tabs-now-fail
