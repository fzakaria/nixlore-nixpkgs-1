From: "trsteel88" <trsteel88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] platformsh: 4.17.0 -> 5.0.13
Date: Sat, 18 May 2024 06:54:30 +0000
Message-ID: <309681.c2118668145@nixpkgs.nixlore.dev>
In-Reply-To: <309681@nixpkgs.nixlore.dev>
References: <309681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309681#issuecomment-2118668145
X-GitHub-Login: trsteel88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trsteel88 are you fixing it? Otherwise I'll fix it

Was just looking at it and it is because the binary is called "platform" rather than "platformsh". I'm not sure what needs to be adjusted to fix this.

Is it line [42](https://github.com/NixOS/nixpkgs/blob/619f889674f841be1ce4a18e9a35afdc095b912c/pkgs/by-name/pl/platformsh/package.nix#L42) and line [50](https://github.com/NixOS/nixpkgs/blob/619f889674f841be1ce4a18e9a35afdc095b912c/pkgs/by-name/pl/platformsh/package.nix#L50)?
