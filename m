From: "SoSeDiK" <SoSeDiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: 0.37.1 -> 0.38.1; hyprcursor: 0.1.5 -> 0.1.6; hyprlandPlugins.hy3: 0.36.0-unstable-2024-03-06 -> 0.38.0
Date: Wed, 10 Apr 2024 21:08:12 +0000
Message-ID: <301899.c2048438506@nixpkgs.nixlore.dev>
In-Reply-To: <301899@nixpkgs.nixlore.dev>
References: <301899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301899#issuecomment-2048438506
X-GitHub-Login: SoSeDiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Not necessarily targeted for this PR, but could you consider adding support for [hyprcursor-util](https://github.com/hyprwm/hyprcursor/tree/main/hyprcursor-util) to allow generation/management of themes?~~
Nvm. I had hyprcursor as a dependency from Hyprland. Including it explicitly manually provides `hyprcursor-util` just fine.
