From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Added new Game pkg for War Thunder, an MMO tank/plane/warship simulator with a native linux client.
Date: Sat, 11 Jan 2025 17:38:00 +0000
Message-ID: <372991.c2585352619@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991#issuecomment-2585352619
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seriously need to rebase / squash those commits into one. Nobody wants to read this commit history of 89 commits with swearwords in every 3rd or so.

Please, also go through https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md. This needs to target master, needs proper commit + PR titles etc.

Several CI jobs are failing, giving you feedback on what needs to be improved as well: You need to run nixfmt, put this in `/pkgs/by-name/...` etc.

I suggest you start reading up on the contributing guide and fix as much as you can.
