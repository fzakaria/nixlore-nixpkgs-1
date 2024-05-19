From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.occ-core
Date: Sun, 19 May 2024 18:15:53 +0000
Message-ID: <312955.c2119319349@nixpkgs.nixlore.dev>
In-Reply-To: <312955@nixpkgs.nixlore.dev>
References: <312955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312955#issuecomment-2119319349
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the `python3Packages.occ-core` version should be in sync with the `opencascade-occt` version, but `opencascade-occt` was upgraded in #309347 without taking this into account
