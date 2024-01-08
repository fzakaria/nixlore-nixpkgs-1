From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `lib.callPackageWith`: Use abort again instead of throw and fix evaluation errors caused by it
Date: Mon, 08 Jan 2024 18:49:16 +0000
Message-ID: <278777.c1881641159@nixpkgs.nixlore.dev>
In-Reply-To: <278777@nixpkgs.nixlore.dev>
References: <278777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278777#issuecomment-1881641159
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge itself caused breakage and blocks channels now:
https://hydra.nixos.org/build/245871962
