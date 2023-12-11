From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Mon, 11 Dec 2023 03:32:59 +0000
Message-ID: <272967.c1849269840@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1849269840
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this looks macOS specific enough that it might not be a bug in Gerbil or its packaging itself, but in how Nix fails to do on macOS the equivalent of `patchelf` on Linux. Still sad, and something we might have to work around on macOS.
