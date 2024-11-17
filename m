From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 256.7 -> 256.8
Date: Sun, 17 Nov 2024 10:38:05 +0000
Message-ID: <356365.c2481158691@nixpkgs.nixlore.dev>
In-Reply-To: <356365@nixpkgs.nixlore.dev>
References: <356365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356365#issuecomment-2481158691
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/356686

The PR for the now‐upstreamed patch was merged some five days before this PR was opened. I’m a little concerned that we merged this without anyone trying to build the merge despite there having been changes to `systemd` in `staging` since the parent of the commit. Admittedly GitHub should surface such things better. (Edit: and I’m not trying to point fingers here, I’ve done some sloppy stuff lately too – just seems like a process problem.)
