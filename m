From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfi: fix gcc-14 build
Date: Wed, 01 Jan 2025 12:50:39 +0000
Message-ID: <369907.c2566996331@nixpkgs.nixlore.dev>
In-Reply-To: <369907@nixpkgs.nixlore.dev>
References: <369907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369907#issuecomment-2566996331
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the best solution, but for future completeness here is some extra information: The [mpfi 1.5.4 tarball](https://perso.ens-lyon.fr/nathalie.revol/softwares/mpfi-1.5.4.tar.bz2) was updated on 2022-04-02, and it includes this compilation fix as well as a few other things. The closest commit to the tarball is 44b3c2313ec79376a197c38d307a01458cd436f1 from 2022-04-01, which was the last code change before 2024. Alternative solutions are to either build from the new tarball or from the closest commit. Importing the patch seems the safest choice.

Thanks for your contribution!
