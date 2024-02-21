From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-run
Date: Wed, 21 Feb 2024 07:42:43 +0000
Message-ID: <289232.c1956059712@nixpkgs.nixlore.dev>
In-Reply-To: <289232@nixpkgs.nixlore.dev>
References: <289232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289232#issuecomment-1956059712
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think anyone would be able to tell where the problem is without your full overlays.
But you can try tracing it from the error you get - which is failing to build `qtbase`.

Also in issue description you wrote:
`nix-build '<nixpkgs>' -A steam-run -o /tmp/result --show-trace`
which would get it from your `nixpkgs` channel, do you lock it to your system one ?
