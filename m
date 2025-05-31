From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Sat, 31 May 2025 12:45:05 +0000
Message-ID: <405934.c2925143757@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2925143757
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it appears that I'm just dumb. I was testing the build via an overlay at the time and was placing the `buildPhase` outside the actual overlay, oops 🤦.

As for the `installPhase`, I resorted to using the `postInstall` hook as that seemed to be the most succinct way of installing and extra binary.

I have raised a PR but apparently need to do some changes before all the tests can pass. I'll let you know when everything is done.

Edit: Everything seems fine now. I would really appreciate all of your opinions on the PR.
