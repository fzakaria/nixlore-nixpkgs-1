From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to choose between gpl3Only and gpl3Plus, deprecate gpl3
Date: Thu, 18 Apr 2024 12:12:31 +0000
Message-ID: <304000.c2063722226@nixpkgs.nixlore.dev>
In-Reply-To: <304000@nixpkgs.nixlore.dev>
References: <304000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304000#issuecomment-2063722226
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> basically just use some git diff-tree magic to list the files that were changed/created, then do callPackage on any of those under by-name, and check the license.

ofBorg runs [`check-meta.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/check-meta.nix), and we can probably add the logic there.
