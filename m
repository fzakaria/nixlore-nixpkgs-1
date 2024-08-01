From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation stdenv regression: folder named `doc` removes itself from $out. Breaking change or unintenionally?
Date: Thu, 01 Aug 2024 07:54:54 +0000
Message-ID: <331472.c2262291841@nixpkgs.nixlore.dev>
In-Reply-To: <331472@nixpkgs.nixlore.dev>
References: <331472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331472#issuecomment-2262291841
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done by the `move-docs.sh` fixup hook. I don't see any recent change around that. Not sure why it was not triggered before.
