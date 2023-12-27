From: "devraza" <devraza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: localsend
Date: Wed, 27 Dec 2023 13:28:57 +0000
Message-ID: <276774.c1870308201@nixpkgs.nixlore.dev>
In-Reply-To: <276774@nixpkgs.nixlore.dev>
References: <276774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276774#issuecomment-1870308201
X-GitHub-Login: devraza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think you're doing anything wrong, I updated my flake with `nix flake update` today and rebuilt with `sudo nixos-rebuild switch --upgrade-all` (as usual) and I encountered the same `The Flutter SDK is not available` error with building `localsend`
