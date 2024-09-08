From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.9.0 -> 4.9.1
Date: Sun, 08 Sep 2024 00:45:55 +0000
Message-ID: <331445.c2336498149@nixpkgs.nixlore.dev>
In-Reply-To: <331445@nixpkgs.nixlore.dev>
References: <331445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331445#issuecomment-2336498149
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why `lean4.passthru.tests on x86_64-darwin` fails (see [here](https://github.com/NixOS/nixpkgs/pull/331445/checks?check_run_id=29814976337)). It passes on Linux now. I don’t have access to macOS so cannot troubleshoot much further.
The same failure seems to occur on Darwin with 4.10.0, see https://github.com/NixOS/nixpkgs/pull/326019.
