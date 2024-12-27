From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ananicy-cpp
Date: Fri, 27 Dec 2024 06:01:36 +0000
Message-ID: <367925.c2563353935@nixpkgs.nixlore.dev>
In-Reply-To: <367925@nixpkgs.nixlore.dev>
References: <367925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367925#issuecomment-2563353935
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, ananicy NixOS module requires `ananicy` (not `-cpp`) even if `ananicy.package` set to something else. And `ananicy` fails because its dependency `schedtool` didn't update for seven years.

https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/nixos/modules/services/misc/ananicy.nix#L124
