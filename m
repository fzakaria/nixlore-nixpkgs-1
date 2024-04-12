From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: override enabled tesseract languages with the in paperless configured ones
Date: Fri, 12 Apr 2024 15:54:03 +0000
Message-ID: <303388.c2052024389@nixpkgs.nixlore.dev>
In-Reply-To: <303388@nixpkgs.nixlore.dev>
References: <303388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303388#issuecomment-2052024389
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not simply override `ocrmypdf` in the paperless pkg, [like so](https://github.com/erikarvstedt/nixpkgs/commit/3d804ec78ce86a91e7d96410cc65d58c88100104)?

This should not produce the same result, as in Sandro's version `ocrmypdf.override { tesseract = tesseract5; }` is using the tesseract defined above in the rec clause, while your version just uses the normal input
