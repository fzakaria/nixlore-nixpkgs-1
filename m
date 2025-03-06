From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.findpython: add nixpkgs python to list of python_cmds
Date: Thu, 06 Mar 2025 21:16:29 +0000
Message-ID: <387365.r2665647242@nixpkgs.nixlore.dev>
In-Reply-To: <387365@nixpkgs.nixlore.dev>
References: <387365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387365#pullrequestreview-2665647242
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

findpython -> argparse ->  infercnv compiles and works on x86_64-linux.
(There are not that many packages that depend on findpython, I only found infercnv and MAGAR, actually.) good to go

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
