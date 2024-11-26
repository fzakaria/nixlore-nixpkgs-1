From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Tue, 26 Nov 2024 06:45:30 +0000
Message-ID: <358941.c2499791864@nixpkgs.nixlore.dev>
In-Reply-To: <358941@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#issuecomment-2499791864
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your use-case or motivation for this package and module?

@Luflosi i use it as a greeter. previously i piped `unl0kr` into `login` for similar effect but unl0kr really isn't meant for that and would output my password to the console if i ever messed up.

the larger demand for this package seems to be as a debugging tool. @MatthewCroughan wanted to review my [Bonsai PR](https://github.com/NixOS/nixpkgs/pull/347818), but without a working DE that's difficult to debug on the phone. a TTY keyboard lets you debug things when you're refactoring the DE itself, it's even more useful during device bringup, when porting new devices.

> postmarketOS has a cool feature on the PinePhone, where you can hold a volume button and press the power button three times to get to a shell if the GUI is not responding.

for anyone interested, that would be [TTYescape](https://wiki.postmarketos.org/wiki/TTYescape). have not looked into that but would be a happy user/tester if anyone pursues that :)
