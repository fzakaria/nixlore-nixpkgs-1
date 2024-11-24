From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textblob: add reason for disabled checks
Date: Sun, 24 Nov 2024 12:22:37 +0000
Message-ID: <358687.c2495972186@nixpkgs.nixlore.dev>
In-Reply-To: <358687@nixpkgs.nixlore.dev>
References: <358687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358687#issuecomment-2495972186
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually package works fine without tests, but it is failing in testing phase.
Should I disable it?

`pythonPackages.nltk` package has it disabled due to it downloading data.
https://github.com/NixOS/nixpkgs/blob/544f509f66bd6a7cd93ad46cb84f96124b1c10b3/pkgs/development/python-modules/nltk/default.nix#L31
