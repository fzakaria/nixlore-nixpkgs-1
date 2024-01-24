From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tome2
Date: Wed, 24 Jan 2024 17:35:42 +0000
Message-ID: <282928.c1908612801@nixpkgs.nixlore.dev>
In-Reply-To: <282928@nixpkgs.nixlore.dev>
References: <282928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282928#issuecomment-1908612801
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were a recent committer to it...

I'm doing a `nix profile install` and not using one of the nix commands that builds from or works directly with a flake file, so I was not aware that I might still have to pass `--impure` as I don't usually need to do this with installations.
