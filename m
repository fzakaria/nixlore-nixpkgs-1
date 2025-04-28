From: "pyquest1" <pyquest1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qstylizer affects spyder: Does not install from repository
Date: Mon, 28 Apr 2025 18:22:35 +0000
Message-ID: <401923.c2836112012@nixpkgs.nixlore.dev>
In-Reply-To: <401923@nixpkgs.nixlore.dev>
References: <401923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401923#issuecomment-2836112012
X-GitHub-Login: pyquest1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi FliegendeWurst,

Updating  nixpkgs channel doesn't seem to solve the problem.

Attempt at a solution.

`[nix-shell:~/ARTIQ/Nix]$ nix-channel --update
unpacking 1 channels...
`
Re-running the qstylizer install gives the same failure.
