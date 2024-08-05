From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digiKam can't find exiftool
Date: Mon, 05 Aug 2024 20:55:54 +0000
Message-ID: <332561.c2269903086@nixpkgs.nixlore.dev>
In-Reply-To: <332561@nixpkgs.nixlore.dev>
References: <332561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332561#issuecomment-2269903086
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it’s never had ExifTool in the `$PATH` so this at least shouldn’t be my fault. It might be as simple as just adding it [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/digikam/package.nix#L179-L185). Looks like we could also patch [`exiftoolbinary.cpp`](https://invent.kde.org/graphics/digikam/-/blob/127d837eb53ea15e883836f9b91118ae2aea2244/core/libs/widgets/metadata/exiftool/exiftoolbinary.cpp).
