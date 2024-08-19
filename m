From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.isNixos
Date: Mon, 19 Aug 2024 07:51:39 +0000
Message-ID: <333977.c2295895710@nixpkgs.nixlore.dev>
In-Reply-To: <333977@nixpkgs.nixlore.dev>
References: <333977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333977#issuecomment-2295895710
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RAVENz46, would adding `stdenv.isNixOS` cause derivations (using stdenv) to differ between NixOS and non-NixOS?

If so, that would require separate builds (NixOS and non-NixOS) of everything on every supported architecture (for Linux)
