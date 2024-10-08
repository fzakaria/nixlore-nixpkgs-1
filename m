From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wolfram
Date: Tue, 08 Oct 2024 13:46:21 +0000
Message-ID: <347090.c2399896927@nixpkgs.nixlore.dev>
In-Reply-To: <347090@nixpkgs.nixlore.dev>
References: <347090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347090#issuecomment-2399896927
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation-wise, the current installer will be reused until `Wolfram_*.sh` becomes incompatible with `Mathematica_*.sh`. This means `generic.nix` can be left untouched.

To maintain conceptual consistency in the naming, the package definition (`default.nix`) can be modified to generate names depending on the version: `mathematica` for version `<= 14.0` and `wolfram` for version `>= 14.1`. However, `mathematica` for version `>= 14.1` probably should be kept for some time due to the great influence of the existing name.

What do you think about this idea?
