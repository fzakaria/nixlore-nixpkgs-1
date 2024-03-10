From: "Hayajiro" <Hayajiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ondsel: init at 2024.1.0
Date: Sun, 10 Mar 2024 15:08:11 +0000
Message-ID: <292995.c1987263535@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995#issuecomment-1987263535
X-GitHub-Login: Hayajiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After moving it to `pkgs/by-name/on/ondsel/package.nix`, Ondsel builds correctly (and that's also the correct place for the package).

As for the Ondsel branding and splash screen: That one doesn't seem to be part of the Ondsel Repo, but patched in afterwards. Whenever you build their source, you get FreeCAD + patches instead. So Ondsel pretending to be Freecad 0.22 is correct. You can confirm that you're running the correct build by checking if the Assembly workbench is available.

Haven't used Ondsel yet, but it seems like some of their code isn't publicly available.

Edit: Branding stuff can be found here and needs to be applied separately: https://github.com/Ondsel-Development/freecad-feedstock
