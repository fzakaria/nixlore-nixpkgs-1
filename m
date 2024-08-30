From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update s390x-unknown-linux-gnu bootstrap-files
Date: Fri, 30 Aug 2024 17:31:49 +0000
Message-ID: <334334.c2322032969@nixpkgs.nixlore.dev>
In-Reply-To: <334334@nixpkgs.nixlore.dev>
References: <334334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334334#issuecomment-2322032969
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice , thanks to everyone who looked at this. Now i managed to build the first ".iso" including the  `base.nix` profile. While requiring a bunch of patches to build natively or at least on the buildserver IBM  gave me. It should be possible to have further pullrequest ready allowing one to build proper system images//installers from the ground up (using the bootstrap files)
