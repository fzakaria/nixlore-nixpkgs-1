From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Mon, 12 May 2025 21:12:57 +0000
Message-ID: <406535.c2874113053@nixpkgs.nixlore.dev>
In-Reply-To: <406535@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#issuecomment-2874113053
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~No idea why the attrpaths eval caught everything but the OBS Studio warning, will fix.~~ Ah, because OBS Studio itself isn't an `overrideAttrs` result.
