From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmw
Date: Thu, 02 Jan 2025 04:34:51 +0000
Message-ID: <370061.c2567278256@nixpkgs.nixlore.dev>
In-Reply-To: <370061@nixpkgs.nixlore.dev>
References: <370061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370061#issuecomment-2567278256
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [`<algorithm>`](https://github.com/OpenMW/openmw/blob/6ac0880cf367de07a1c7a8218a94f31c13902f12/components/bsa/bsa_file.cpp#L29) backport does indeed fix `bsa_file.cpp`. I'm running a build to see if it there are more out of scope function calls.
