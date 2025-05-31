From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --specialisation nonexistent (wrong name( does not print any error message
Date: Sat, 31 May 2025 21:48:29 +0000
Message-ID: <412749.c2925781536@nixpkgs.nixlore.dev>
In-Reply-To: <412749@nixpkgs.nixlore.dev>
References: <412749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412749#issuecomment-2925781536
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should print an error:

https://github.com/NixOS/nixpkgs/blob/7282cb574e0607e65224d33be8241eae7cfe0979/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L967

Maybe you're ignoring `stderr`? (i.e. you're only looking at `stdout`)
