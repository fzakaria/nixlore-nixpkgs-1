From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: switch to openexr_3
Date: Sun, 22 Dec 2024 11:45:11 +0000
Message-ID: <366939.c2558427332@nixpkgs.nixlore.dev>
In-Reply-To: <366939@nixpkgs.nixlore.dev>
References: <366939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366939#issuecomment-2558427332
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, even more correct solution would be to update [default openexr version from 2 to 3](https://github.com/NixOS/nixpkgs/blob/296c5eb9769d5acf7eb18118365798b9c05b286c/pkgs/top-level/all-packages.nix#L10368) . But that's much bigger task.
