From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: add the plumed patches
Date: Thu, 16 Nov 2023 14:47:44 +0000
Message-ID: <267703.c1814596157@nixpkgs.nixlore.dev>
In-Reply-To: <267703@nixpkgs.nixlore.dev>
References: <267703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267703#issuecomment-1814596157
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a general problem with plumed,.I guess. The model of incorporation to a set.og packages is, that plumed will patch the source code of the interfaced programmes. Basically patches that are bundled with the plumed distribution. At the moment it's only gromacs, but there are other that operate in this model https://www.plumed.org/doc-v2.9/user-doc/html/_installation.html#Patching

So for diverging versions we can always think about backporting the plumed patches or pinning the MD codes. Both solutions are suboptimal but workable.
