From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clipgrab: segmentation fault
Date: Sat, 24 May 2025 10:55:39 +0000
Message-ID: <410391.c2906770434@nixpkgs.nixlore.dev>
In-Reply-To: <410391@nixpkgs.nixlore.dev>
References: <410391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410391#issuecomment-2906770434
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually seems to be happening all the time due to the incompatibilities between clipgrab and yt-dlp. Upgrading to the latest version seems to fix this.
