From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvi
Date: Fri, 14 Nov 2025 14:50:57 +0000
Message-ID: <382978.c3533142169@nixpkgs.nixlore.dev>
In-Reply-To: <382978@nixpkgs.nixlore.dev>
References: <382978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382978#issuecomment-3533142169
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, #442968 currently enables widechar support but keeps recovery files in `/tmp` to preserve existing behavior (NixOS uses `systemd-tmpfiles` for both `/tmp` and `/var/tmp`, but perhaps you are using nixpkgs on another OS?). There is also a stylistic difference between our PRs is that mine uses the `maintainers/scripts/debian-patches.sh` script whereas yours downloads the patches itself.
