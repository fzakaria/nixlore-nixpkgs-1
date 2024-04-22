From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Remove all uses of `lib.mdDoc`
Date: Mon, 22 Apr 2024 14:20:51 +0000
Message-ID: <300735.c2069630761@nixpkgs.nixlore.dev>
In-Reply-To: <300735@nixpkgs.nixlore.dev>
References: <300735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300735#issuecomment-2069630761
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stuebinm The offending option is actually printed: https://github.com/ngi-nix/ngipkgs/actions/runs/8780863139/job/24091654727#step:4:108 It seems that this occurrence of `lib.mdDoc` has been removed in the meantime, so I'll try updating the nixpkgs input of that Flake. We evaluate all of NixOS, i.e. all default modules of it, since we're generating option documentation, so it's not really relevant to trace down single occurrences. If it's somewhere in NixOS, it will fail our build.
