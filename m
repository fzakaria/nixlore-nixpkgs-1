From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nushell: NIX_LD and NIX_LD_LIBRARY_PATH not accessible by default
Date: Thu, 21 Mar 2024 13:31:42 +0000
Message-ID: <297449.c2012307174@nixpkgs.nixlore.dev>
In-Reply-To: <297449@nixpkgs.nixlore.dev>
References: <297449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297449#issuecomment-2012307174
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also shouldn't LOGIN_OPTION=''' be just LOGIN_OPTION=''? I've spent way too much time debugging this, but now it works.

The snippet I pasted came straight from nix, the first quote is there to escape the second one (inside a `''`-delimited string)

> So if it's not nushell's fault, closing?

Indeed 😁
