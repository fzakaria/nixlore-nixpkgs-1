From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Games Launcher desktop icon blurry
Date: Tue, 15 Oct 2024 18:02:25 +0000
Message-ID: <348764.c2414677299@nixpkgs.nixlore.dev>
In-Reply-To: <348764@nixpkgs.nixlore.dev>
References: <348764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348764#issuecomment-2414677299
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤷‍♀️ Maybe the issue is that the package is installing [128×128 icon](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/blob/main/flatpak/com.heroicgameslauncher.hgl.png) as 512×512:

https://github.com/NixOS/nixpkgs/blob/8609d17447964810e17fcf2d80dc30439d3bc01e/pkgs/games/heroic/default.nix#L93
