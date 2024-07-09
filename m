From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: pin to python311
Date: Tue, 09 Jul 2024 12:45:32 +0000
Message-ID: <325746.c2217616730@nixpkgs.nixlore.dev>
In-Reply-To: <325746@nixpkgs.nixlore.dev>
References: <325746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325746#issuecomment-2217616730
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/325179 should resolve this once it hits unstable -- `plex-mpv-shim` currently builds for me on `master` with this change. Pinning to 3.11 should not be required.
