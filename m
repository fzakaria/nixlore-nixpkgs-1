From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU-cobol is not providing binaries
Date: Tue, 05 Nov 2024 10:27:18 +0000
Message-ID: <353642.c2456796116@nixpkgs.nixlore.dev>
In-Reply-To: <353642@nixpkgs.nixlore.dev>
References: <353642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353642#issuecomment-2456796116
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's because the package has multiple outputs and the binaries are in the `bin` output. If you put it in `nativeBuildInputs` instead of `buildInputs` it should work.

Thanks for your response. Switching `buildInputs` with `nativeBuildInputs` just causes the `nix-build`command to freeze with no additional output. ![Bildschirmfoto vom 2024-11-05 11-24-36](https://github.com/user-attachments/assets/636259c9-9ee3-49ee-b539-38d3a9bc742d)

Very odd behavior. And having the cobol compiler in my shell session would be very helpful.
