From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fluidsynth MIDI port not detected in Bottles / Heroic / possibly other launchers
Date: Sun, 24 Mar 2024 17:33:00 +0000
Message-ID: <298672.c2016880470@nixpkgs.nixlore.dev>
In-Reply-To: <298672@nixpkgs.nixlore.dev>
References: <298672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298672#issuecomment-2016880470
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if you override `heroic` to add `fluidsynth`?
```nix
(heroic.override {
  extraLibraries = pkgs: [
    pkgs.fluidsynth
  ]
})
```
