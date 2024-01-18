From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: patch to fix libobs.po on arm64
Date: Thu, 18 Jan 2024 16:17:02 +0000
Message-ID: <275221.c1898794157@nixpkgs.nixlore.dev>
In-Reply-To: <275221@nixpkgs.nixlore.dev>
References: <275221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275221#issuecomment-1898794157
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good morning!
The second hunk of the patch didn't seem to be needed in my setup, so to reduce possible future conflicts I opted to not include it.
Instead of fetching directly, I needed to adjust the patch slightly to work with the slightly different version included in Nixos (the line number changed by one, so the patch application warns about being slightly dirty). I also didn't want to add load to Alpine's hosting. It still worked with the warning, so I could easily adjust this PR to fetch it if desired.
