From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: explicitly set commit hash to "Nixpkgs"
Date: Wed, 18 Jun 2025 22:46:05 +0000
Message-ID: <417830.c2985931873@nixpkgs.nixlore.dev>
In-Reply-To: <417830@nixpkgs.nixlore.dev>
References: <417830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417830#issuecomment-2985931873
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the tool works by reading the first 1KiB of the file (which when uncompressed contains the header metadata) and if it can't find any it silently fails. When it reads a GZipped tarball it's just going to see nonsense.
