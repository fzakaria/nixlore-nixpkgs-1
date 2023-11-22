From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 22 Nov 2023 00:22:05 +0000
Message-ID: <268378.c1821899534@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1821899534
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think it would make sense to stick to the less ambitious buildPythonApplication instead

Agreed, if anything, like mentioned before, this should be moved to ``python-packages/by-name``, added to ``python-packages.nix``, and a patch consisting of more or less pyproject.toml and fixing the aforementioned crimes, which we then just ``fetchpatch`` that upstream PR's diff into this package.
