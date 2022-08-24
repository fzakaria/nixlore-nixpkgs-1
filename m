From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package structure
Date: Wed, 24 Aug 2022 14:50:06 +0000
Message-ID: <295042.c1988794646@nixpkgs.nixlore.dev>
In-Reply-To: <295042@nixpkgs.nixlore.dev>
References: <295042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295042#issuecomment-1988794646
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk also talked to me about cleaning up the file structure in other ways in nixpkgs, in particular things like:
- Cleanly separating package definitions and nixos, mainly by moving the `doc` directory to something like `pkgs/doc`. Also suggested was renaming `pkgs` to `nixpkgs`
- Cleaning up the structure under `pkgs` in general
