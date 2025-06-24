From: "AkinoKaede" <AkinoKaede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Tue, 24 Jun 2025 15:48:21 +0000
Message-ID: <419596.c3001026451@nixpkgs.nixlore.dev>
In-Reply-To: <419596@nixpkgs.nixlore.dev>
References: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3001026451
X-GitHub-Login: AkinoKaede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > failed to find "lima-guestagent.Linux-aarch64"
> > system: "aarch64-darwin"
> > Your environment appears to be Arm on Arm (aarch64-darwin).
> 
> In this case, lima does not require additional guest agents. Did the previous Lima 1.0.7 package work in your environment?

Yes, 59138c7667b7970d205d6a05a8bfa2d78caa3643 is works. 
https://github.com/NixOS/nixpkgs/blob/59138c7667b7970d205d6a05a8bfa2d78caa3643/pkgs/applications/virtualization/lima/default.nix
