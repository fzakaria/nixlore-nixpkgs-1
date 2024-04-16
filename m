From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Icecast: add test module and minor fix.
Date: Tue, 16 Apr 2024 08:06:43 +0000
Message-ID: <303027.c2058488081@nixpkgs.nixlore.dev>
In-Reply-To: <303027@nixpkgs.nixlore.dev>
References: <303027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303027#issuecomment-2058488081
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Password management on nix is a PITA, it's kinda embarrassing that so much software *still* requires plaintext passwords stored directly inside config files, and it's expected that there will never be a break in, never be on plaintext storage, and requires special care from the sys-admin / distros to remain secure.

instead of using a hard-coded xml template maybe have a look at using the [toXML function](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-toXML), not sure if we can defer that to runtime or keep that config-file out of the nix store.
