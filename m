From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-channel: don't set `nix-path`
Date: Sun, 28 Jul 2024 11:32:42 +0000
Message-ID: <327683.c2254484595@nixpkgs.nixlore.dev>
In-Reply-To: <327683@nixpkgs.nixlore.dev>
References: <327683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327683#issuecomment-2254484595
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged #323613 which implements the first mitigation

> print a clear warning in the activation script if the channel data still exists in /nix/var/... and can therefore still be found by Nix
