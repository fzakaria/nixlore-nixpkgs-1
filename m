From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-janitor: 0.2.0 -> 0.3.1
Date: Sun, 26 May 2024 16:18:36 +0000
Message-ID: <314853.r2079685999@nixpkgs.nixlore.dev>
In-Reply-To: <314853@nixpkgs.nixlore.dev>
References: <314853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314853#pullrequestreview-2079685999
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To not break cross, you need to check if you can execute `$out/bin/janitor` during the build - either natively or via an emulator.
