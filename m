From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsigrokdecode: 0.5.3-unstable-2023-10-23 -> 0.5.3-unstable-2024-10-01
Date: Thu, 02 Jan 2025 22:08:46 +0000
Message-ID: <370372.c2568442128@nixpkgs.nixlore.dev>
In-Reply-To: <370372@nixpkgs.nixlore.dev>
References: <370372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370372#issuecomment-2568442128
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! Nice, any chance you could take a look at bumping the other sigrok derivations as well? Not sure any of them have any worthwhile changes, but it's been a long time...

Done! I went over the projects in https://sigrok.org/gitweb/ and updated libsigrok to the latest version as well. The rest of the projects seem to have non-important updates, mainly around the build system or compile time options. I tested this a bit with python3Packages.sigrok and smuview and still seems to work.
