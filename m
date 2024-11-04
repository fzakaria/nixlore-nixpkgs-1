From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU-cobol is not providing binaries
Date: Mon, 04 Nov 2024 21:05:32 +0000
Message-ID: <353642.c2455700631@nixpkgs.nixlore.dev>
In-Reply-To: <353642@nixpkgs.nixlore.dev>
References: <353642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353642#issuecomment-2455700631
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's because the package has multiple outputs and the binaries are in the `bin` output. If you put it in `nativeBuildInputs` instead of `buildInputs` it should work.

While this is most likely the issue in the first mention. Shouldn't gnu-cobol provide these binaries in a nix-shell environment as shown in the screenshot?
