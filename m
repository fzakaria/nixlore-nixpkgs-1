From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: 3.00 fails to build on NixOS 25.05 when enabling services.transmission
Date: Fri, 06 Jun 2025 01:27:38 +0000
Message-ID: <414072.c2947625531@nixpkgs.nixlore.dev>
In-Reply-To: <414072@nixpkgs.nixlore.dev>
References: <414072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414072#issuecomment-2947625531
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is now in nixos-25.05, sorry for the earlier misinformation.

update your channels or flake. please reopen this issue if it still occurs.

The original commit which caused the failure is not yet in nixos-unstable, follow https://nixpk.gs/pr-tracker.html?pr=413829 if it breaks on nixos-unstable.
