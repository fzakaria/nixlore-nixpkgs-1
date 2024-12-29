From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.3.0 -> 18.4.0
Date: Sun, 29 Dec 2024 22:42:10 +0000
Message-ID: <368682.c2564856864@nixpkgs.nixlore.dev>
In-Reply-To: <368682@nixpkgs.nixlore.dev>
References: <368682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368682#issuecomment-2564856864
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't think protoc is needed anymore because of [atuinsh/atuin#2122](https://github.com/atuinsh/atuin/pull/2122)
> 
> https://github.com/NixOS/nixpkgs/blob/c9f456aaad5888b0e7745f0bbe91ab1b73fb838f/pkgs/by-name/at/atuin/package.nix#L47-L50
> 
> (sorry, this is my first time trying to update something here, i made a fork and was trying to figure out how to get macOS' cargoHash but then the bot opened this...not sure if i'm supposed to comment...)

Are you yourself on macOS? If so, just replace the hash with an empty string, try to build and get the hash from the resulting error message. 

If not, I have no idea. That was actually something I was also trying to figure out.
