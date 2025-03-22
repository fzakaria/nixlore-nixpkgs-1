From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: qr-backup
Date: Sat, 22 Mar 2025 01:36:11 +0000
Message-ID: <343799.c2744875685@nixpkgs.nixlore.dev>
In-Reply-To: <343799@nixpkgs.nixlore.dev>
References: <343799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343799#issuecomment-2744875685
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes for the record:
- Licensing information is found in the `docs` directory.
- `qr-backup` is licensed `CC0-1.0` (`lib.licenses.cc0`); however, the source distribution also includes a vendored font from `dejavu_fonts` (`lib.licenses.free`).
  This font is not used by, nor included in the installed program. It is only included in the source distribution for convenience, in the event the system does not already have a TTF font.
