From: "NewDawn0" <NewDawn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Fri, 13 Dec 2024 18:40:46 +0000
Message-ID: <364975.c2542039773@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#issuecomment-2542039773
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m facing an issue with some failing tests, specifically the `Eval / Outpaths (<system>)`, where `<system>` is any of the tested systems like `aarch64-linux`, for example. It seems to fail because it can't `NewDawn0` in `maintainer-list.nix`, but I’ve double-checked and confirmed that it is correctly listed there.

Could someone help me debug this? Thanks in advance!
