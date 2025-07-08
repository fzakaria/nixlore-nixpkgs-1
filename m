From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymatgen: disable test that crashes on Darwin
Date: Tue, 08 Jul 2025 23:29:48 +0000
Message-ID: <422968.c3050578179@nixpkgs.nixlore.dev>
In-Reply-To: <422968@nixpkgs.nixlore.dev>
References: <422968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422968#issuecomment-3050578179
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you even building it with python 3.11? The attrset is gone!

`nix-build -I nixpkgs=. -A python311Packages.pymatgen`

Should I not do that? Or, is it not doing what I think it's doing?
