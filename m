From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `woeusb-ng`: Missing dependency on `ntfs3g` and requirement for `boot.supportedFilesystems = [ "ntfs" ];`
Date: Thu, 11 Jun 2026 10:51:05 +0000
Message-ID: <308518.c4679766719@nixpkgs.nixlore.dev>
In-Reply-To: <308518@nixpkgs.nixlore.dev>
References: <308518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308518#issuecomment-4679766719
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested a rebuild and it didn't rebuild the kernel so I'm guessing it will work fine either way. I think https://github.com/NixOS/nixpkgs/commit/c7a64c7213bdd765b90641549f5365b78b779776 may have accidentally made the boot module option not actually do anything, that's why it works now. Or maybe it was always supposed to be built and the previous config was the wrong one? This doesn't feel like the right solution, but I guess if anyone else runs into this they can open a new issue.
