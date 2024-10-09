From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luarocks-packages-updater runs into rate limits
Date: Wed, 09 Oct 2024 13:48:44 +0000
Message-ID: <347478.c2402403985@nixpkgs.nixlore.dev>
In-Reply-To: <347478@nixpkgs.nixlore.dev>
References: <347478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347478#issuecomment-2402403985
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems luarocks-nix is doing the downloading here:

https://github.com/nix-community/luarocks-nix/blob/9d0440da358eac11afdbef392e2cf3272a8c7101/src/luarocks/fetch.lua#L109

(and that's where it's failing now). How do I configure this to use my PAT?
