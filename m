From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki-init service fails when using sqlite
Date: Sat, 11 Nov 2023 14:31:30 +0000
Message-ID: <266761.c1806831976@nixpkgs.nixlore.dev>
In-Reply-To: <266761@nixpkgs.nixlore.dev>
References: <266761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266761#issuecomment-1806831976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't even knew sqlite was an option. There is no nixos test for it: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/mediawiki.nix

Looking at the error message, it doesn't seem like this ever worked, since it creates the sqlite database inside the data directory. Maybe we should drop the sqlite option until someone comes up with a proper fix.
