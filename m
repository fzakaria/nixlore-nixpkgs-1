From: "coffeemonk" <coffeemonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digiKam can't find exiftool
Date: Wed, 26 Feb 2025 20:00:34 +0000
Message-ID: <332561.c2686064291@nixpkgs.nixlore.dev>
In-Reply-To: <332561@nixpkgs.nixlore.dev>
References: <332561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332561#issuecomment-2686064291
X-GitHub-Login: coffeemonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seeing this in a fresh MacOS install (using homebrew). Confirmed ExifTool is installed and in PATH.

Was able to correct by going into Preferences > Metadata and clicking "change" button next to "exiftool", then finding the previously existing homebrew exiftool binary.

FWIW, when I first opened the "change" selection, it did appear to have an exiftool binary in the digikam application installation directories.
