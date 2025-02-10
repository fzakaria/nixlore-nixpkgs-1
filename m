From: "Burtannia" <Burtannia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: semaphore-compat-1.0.0
Date: Mon, 10 Feb 2025 05:23:04 +0000
Message-ID: <380815.c2646948547@nixpkgs.nixlore.dev>
In-Reply-To: <380815@nixpkgs.nixlore.dev>
References: <380815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380815#issuecomment-2646948547
X-GitHub-Login: Burtannia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just realised that 9.4.x isn't even considered a current stable release of GHC anymore so idk whether it's even worth taking the time to fix this.

For those that are new to Hix and find this issue, you can update the version of GHC used by Hix for the default environment by adding the following to your flake outputs:
`compiler = ghc96`
or whatever version you prefer.
