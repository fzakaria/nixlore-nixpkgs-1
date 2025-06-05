From: "Orisphera" <Orisphera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: 3.00 fails to build on NixOS 25.05 when enabling services.transmission
Date: Thu, 05 Jun 2025 08:39:59 +0000
Message-ID: <414072.c2943268789@nixpkgs.nixlore.dev>
In-Reply-To: <414072@nixpkgs.nixlore.dev>
References: <414072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414072#issuecomment-2943268789
X-GitHub-Login: Orisphera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should be fixed now, https://github.com/NixOS/nixpkgs/pull/413994
>
> close this issue if it works.

It still fails on my system. Also, it builds fine when importing nixpkgs in nix-shell (`nix-shell -p "(import <nixos> {}).transmission_3" --run ""`)
