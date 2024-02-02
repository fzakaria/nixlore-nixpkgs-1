From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpi: split dev into separate output, reduce closure size
Date: Fri, 02 Feb 2024 15:36:54 +0000
Message-ID: <285522.c1924116011@nixpkgs.nixlore.dev>
In-Reply-To: <285522@nixpkgs.nixlore.dev>
References: <285522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285522#issuecomment-1924116011
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce: gromacs and dbcsr are ok. The build failure of python3Packages.hoomd-blue is unrelated to MPI.

@GrahamcOfBorg build gromacsMpi dbcsr
