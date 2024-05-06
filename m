From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p python39Packages.debugpy` fails
Date: Mon, 06 May 2024 18:18:29 +0000
Message-ID: <309603.c2096639334@nixpkgs.nixlore.dev>
In-Reply-To: <309603@nixpkgs.nixlore.dev>
References: <309603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309603#issuecomment-2096639334
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages` aren't in the repo. You need to use `python310Packages` or `python311Packages`
