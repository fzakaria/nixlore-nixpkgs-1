From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame: skip failing tests
Date: Tue, 05 Mar 2024 01:22:45 +0000
Message-ID: <293361.c1977772378@nixpkgs.nixlore.dev>
In-Reply-To: <293361@nixpkgs.nixlore.dev>
References: <293361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293361#issuecomment-1977772378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293361` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- python311Packages.pygame-gui
- python311Packages.pygame-gui.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.pygame
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
- python312Packages.pygame.dist
- python312Packages.pygetwindow
- python312Packages.pygetwindow.dist
- python312Packages.pyrect
- python312Packages.pyrect.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist

  25 packages built:

- _20kly
- brutalmaze
- brutalmaze.dist
- easyabc
- endgame-singularity
- endgame-singularity.dist
- frescobaldi
- frescobaldi.dist
- pysolfc
- pysolfc.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.pyautogui
- python311Packages.pyautogui.dist
- python311Packages.pygame
- python311Packages.pygame.dist
- python311Packages.pygetwindow
- python311Packages.pygetwindow.dist
- python311Packages.pyrect
- python311Packages.pyrect.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- video2midi
