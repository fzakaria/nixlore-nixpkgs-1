From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mini-RFC: Tagging GNOME collection for updating purposes
Date: Thu, 18 Jul 2024 06:09:34 +0000
Message-ID: <327572.c2235700026@nixpkgs.nixlore.dev>
In-Reply-To: <327572@nixpkgs.nixlore.dev>
References: <327572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327572#issuecomment-2235700026
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that not all packages we consider part of `gnome` collection use the update script for one reason or another. This was the primary thing I wanted to address since filtering commits during rebase is not that hard, compared to gathering all the packages for update in the first place.

It might be similarly useful for e.g. Budgie, which uses `nix-update-script`.
