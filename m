From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Mon, 19 May 2025 08:29:25 +0000
Message-ID: <391730.c2890108162@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2890108162
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou this will take a PR to fix, so please open up new issue with the logs and your system information and tag me in it. Also, could you try building the package with the `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` and report back if it worked in the new issue?
And some context of the hardware/setup would be nice :) seems like there is a difference if you are using nix darwin and nix standalone on apple hardware: #401364.
