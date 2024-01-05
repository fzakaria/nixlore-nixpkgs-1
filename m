From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keybase-gui: update to 6.2.4
Date: Fri, 05 Jan 2024 15:01:37 +0000
Message-ID: <278795.c1878813369@nixpkgs.nixlore.dev>
In-Reply-To: <278795@nixpkgs.nixlore.dev>
References: <278795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278795#issuecomment-1878813369
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The links above update both `keybase`/`kbfs` https://github.com/NixOS/nixpkgs/pull/278033 and `keybase-gui` https://github.com/NixOS/nixpkgs/pull/278346. It was only the former that fixed the certificate issue, `keybase-gui` I just updated because it wasn't up to date.

If in current master you do `nix-build . -A keybase-gui`, do you get an error still?
