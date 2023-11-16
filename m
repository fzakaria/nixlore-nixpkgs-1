From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: add the plumed patches
Date: Thu, 16 Nov 2023 11:26:01 +0000
Message-ID: <267703.c1814258553@nixpkgs.nixlore.dev>
In-Reply-To: <267703@nixpkgs.nixlore.dev>
References: <267703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267703#issuecomment-1814258553
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to avoid having two Gromacs version.

What I could do is override plumed2 to use an unreleased source if you prefer. The main reason I didn't do it is because plumed2 is always going to be catching up to Gromacs. And each release of Gromacs is going to be delayed a little bit in nixpkgs because of that. But you know best what the context is for this package.
