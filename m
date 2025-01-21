From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: screen when cross-compiling x86_64-linux -> aarch64-linux
Date: Tue, 21 Jan 2025 19:45:56 +0000
Message-ID: <371238.c2605598324@nixpkgs.nixlore.dev>
In-Reply-To: <371238@nixpkgs.nixlore.dev>
References: <371238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371238#issuecomment-2605598324
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know enough about NixOS to confidently say that I'm having the same issue.

I'm trying to build an SD image for a raspberry pi 3. I'm basically following [https://blog.janissary.xyz/posts/nixos-install-custom-image](https://blog.janissary.xyz/posts/nixos-install-custom-image)

> pty.c: In function 'OpenPTY':
   pty.c:338:7: error: implicit declaration of function 'openpty'; did you mean 'OpenPTY'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
