From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.cmake
Date: Wed, 03 Apr 2024 21:12:18 +0000
Message-ID: <271428.c2035602590@nixpkgs.nixlore.dev>
In-Reply-To: <271428@nixpkgs.nixlore.dev>
References: <271428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271428#issuecomment-2035602590
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this ever work? I went back to 22.05 and even 20.03 and it fails with the same error there.

Does upstream cmake support being built statically? Perhaps we should just fail early if someone tries to do this (and possibly nudge them in the direction that they probably want to move cmake to their `nativeBuildInputs` instead)?
