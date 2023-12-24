From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 27.3.5 -> 28.1.0
Date: Sun, 24 Dec 2023 12:53:44 +0000
Message-ID: <274692.c1868510291@nixpkgs.nixlore.dev>
In-Reply-To: <274692@nixpkgs.nixlore.dev>
References: <274692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274692#issuecomment-1868510291
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`installPhase` fails
```
♦ Hint TTF dist/Iosevka/TTF/Iosevka-HeavyOblique.ttf <- dist/Iosevka/TTF-Unhi...
♦ Hint TTF dist/Iosevka/TTF/Iosevka-ExtendedHeavy.ttf <- dist/Iosevka/TTF-Unh...
♦ Hint TTF dist/Iosevka/TTF/Iosevka-ExtendedHeavyOblique.ttf <- dist/Iosevka/...
♦ Hint TTF dist/Iosevka/TTF/Iosevka-ExtendedHeavyItalic.ttf <- dist/Iosevka/T...
♦ Hint TTF dist/Iosevka/TTF/Iosevka-ExtendedThin.ttf <- dist/Iosevka/TTF-Unhi...
Finished with 492 targets updated.buildPhase completed in 14 minutes 30 seconds
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
install: missing destination file operand after '/nix/store/jw2czh94jqappgljn2nx9a606zqi0dkk-Iosevka-28.0.0/share/fonts/truetype'
Try 'install --help' for more information.
```
