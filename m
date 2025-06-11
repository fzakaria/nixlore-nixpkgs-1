From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: Doesn't properly show fractional part of memory usage of processes
Date: Wed, 11 Jun 2025 15:39:58 +0000
Message-ID: <414830.c2963317310@nixpkgs.nixlore.dev>
In-Reply-To: <414830@nixpkgs.nixlore.dev>
References: <414830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414830#issuecomment-2963317310
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look, this is an environment issue with how shell variables are handled in Nix commands. There's nothing we can do; you need to fix your own locale.
