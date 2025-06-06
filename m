From: "dgramop" <dgramop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcc: Disable broken-on-darwin man pages output
Date: Fri, 06 Jun 2025 04:36:38 +0000
Message-ID: <413537.c2948052903@nixpkgs.nixlore.dev>
In-Reply-To: <413537@nixpkgs.nixlore.dev>
References: <413537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413537#issuecomment-2948052903
X-GitHub-Login: dgramop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! would you advise that I backport to 25.05 ([which also uses 4.5.0](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/sd/sdcc/package.nix#L35)), since this is a bugfix? 

or is this something that maintainers typically do by adding the backport PR labels?
