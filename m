From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Switch the `pkgs/by-name` check to a separate repository
Date: Tue, 26 Mar 2024 20:18:23 +0000
Message-ID: <297901.c2021386885@nixpkgs.nixlore.dev>
In-Reply-To: <297901@nixpkgs.nixlore.dev>
References: <297901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297901#issuecomment-2021386885
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drafted because I noticed a minor problem that would occur with the follow-up removal PR, where I wanted to be able to remove `pkgs/test/nixpkgs-check-by-name` but persist its `./scripts` in `pkgs/test/check-by-name`. Would cause a CI failure though unless I'd delay moving `pkgs/test/nixpkgs-check-by-name/scripts/pinned-version.txt` for _another_ PR. I'll do the alternative of moving it now, so that the follow-up PR will _only_ remove things.
