From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sh hx` fails
Date: Mon, 15 Apr 2024 07:26:24 +0000
Message-ID: <304186.c2055835243@nixpkgs.nixlore.dev>
In-Reply-To: <304186@nixpkgs.nixlore.dev>
References: <304186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304186#issuecomment-2055835243
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can run `hx` in kitty just fine, it works normally. Running `kitty hx` works as well (my user shell is `nushell`), just as `kitty sh hx` did before (`sh` should be bash on my system).

I didn't think of running the following in an already open kitty window:
```
$ sh hx                                                                                                                                      
/run/current-system/sw/bin/hx: /run/current-system/sw/bin/hx: cannot execute binary file
```
Other programs work however, like `kitty sh aerc`.

If i run `bash` and then `hx` in kitty, it also works without a problem. So i'm confused.

So is this a problem with the `helix` package? @danth @yusdacra @zowoq
