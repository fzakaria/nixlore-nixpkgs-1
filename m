From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 18:42:15 +0000
Message-ID: <299618.c2028438878@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2028438878
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I updated https://github.com/NixOS/nixpkgs/pull/288841 to the new lockfile format, here's how you could do extra dub dependencies:
https://github.com/NixOS/nixpkgs/blob/dae2ee5c84d647add18220d5dbf14a4d8784cfd3/pkgs/applications/misc/inochi2d/generic.nix#L62-L73
