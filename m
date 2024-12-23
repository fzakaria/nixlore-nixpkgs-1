From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix xpraWithNvenc build
Date: Mon, 23 Dec 2024 07:47:33 +0000
Message-ID: <365793.c2559090616@nixpkgs.nixlore.dev>
In-Reply-To: <365793@nixpkgs.nixlore.dev>
References: <365793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365793#issuecomment-2559090616
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only strictly required if strictDeps = true

`nix eval -f . xpraWithNvenc.strictDeps` says `true` so I suppose some other input does do this.

Should it be added anyway somewhere for clarity? So far, `python3` is only in `propagatedBuildInputs` and I'm not 100% certain where `buildPythonApplication` puts those.
