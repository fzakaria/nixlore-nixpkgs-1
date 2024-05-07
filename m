From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p python39Packages.debugpy` fails
Date: Tue, 07 May 2024 09:17:15 +0000
Message-ID: <309603.c2097832862@nixpkgs.nixlore.dev>
In-Reply-To: <309603@nixpkgs.nixlore.dev>
References: <309603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309603#issuecomment-2097832862
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case is to provide several dev shell  for a python lib I develop. That's why I care for python39 while it is not EOL. I *think* we need to use an older debugpy for python39. Does nixpkgs provides this kind of facility?
