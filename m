From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 21 Nov 2023 11:37:07 +0000
Message-ID: <267259.c1820750800@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1820750800
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, there seems to be no short-time solution so we should stick with the hashes until there is an official solution provided. I linked the issue where the most communication/responses from the proton vpn-team were in in the issue above (you already participate)
> 
> https://www.reddit.com/r/ProtonVPN/s/FJxY6a0aoM How long, do we want to keep the previous version? If we could get it merged before the branch-off I would be in favor of removing the old and archived one. People who require it can still pull the derivation out of nixpkgs as overlay. [ArchLinux](https://www.reddit.com/r/ProtonVPN/comments/174pv4a/comment/k4b46mi/) flagged it already a month ago just for comparison.

The old one doesn't even work for me properly anymore it returns some API error when trying to log in so I'm in favor of just removing it outright.
