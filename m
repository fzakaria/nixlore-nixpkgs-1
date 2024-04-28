From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sun, 28 Apr 2024 13:30:03 +0000
Message-ID: <292468.c2081485920@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081485920
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @inclyc could your `escaping-with` check be ran stand-alone?
> 
> That'd be great to have for CI in Nixpkgs.

Yes. 

https://github.com/nix-community/nixd/blob/main/libnixf/tools/nixf-tidy.cpp

`nixf-tidy`, processes the file (stdin) and emit JSON diagnostics.

I have a draft action here: https://github.com/inclyc/nixf-tidy-action/blob/main/src/main.ts maybe someone would like to integrate it?
