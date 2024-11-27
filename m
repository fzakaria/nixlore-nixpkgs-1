From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `nixVersions.{git,nix_2_25_meson}`: init
Date: Wed, 27 Nov 2024 21:34:52 +0000
Message-ID: <359030.c2504803969@nixpkgs.nixlore.dev>
In-Reply-To: <359030@nixpkgs.nixlore.dev>
References: <359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359030#issuecomment-2504803969
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed this a bit with @Mic92, async.
Copying from Nix to Nixpkgs is probably not the final workflow, although get some use out of it for a while, as expressions are still evolving more than normal at the moment.
It would also work best when Nix upstream uses `nixos-unstable`, though Nixpkgs will occasionally have to lead some of the changes.
In my experience, when syncing expressions, it helps to have similarity, even if you have to revert some sections when copying. Every project is different though.
