From: "CrepeGoat" <CrepeGoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig_0_11
Date: Sat, 04 May 2024 06:47:36 +0000
Message-ID: <299091.c2094052303@nixpkgs.nixlore.dev>
In-Reply-To: <299091@nixpkgs.nixlore.dev>
References: <299091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299091#issuecomment-2094052303
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm that `nix-shell -p zig` now works (and as mentioned installs zig 0.12.0), thanks @iFreilicht !

> I'm not sure if this should be closed, since the issue still persists for Zig 0.11...

I have no comments here, just confirming that the linked PR seems to fix my particular issue.
