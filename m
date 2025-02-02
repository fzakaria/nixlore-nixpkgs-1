From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: automatic version switching prevents multiple versions being available at the same time
Date: Sun, 02 Feb 2025 13:16:09 +0000
Message-ID: <378786.c2629392798@nixpkgs.nixlore.dev>
In-Reply-To: <378786@nixpkgs.nixlore.dev>
References: <378786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378786#issuecomment-2629392798
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should make the steam compat name overridable, then someone who want to install multiple versions from older tarballs could do so, whilst we keep the other function (not needing to update all games after each update of proton-ge), might that fit your need?

We would still miss those versions that are non-overridable (unless you override src instead of the nixpkgs).
