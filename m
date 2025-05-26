From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-music-app: 3.2.2 -> 3.3.0
Date: Mon, 26 May 2025 11:42:53 +0000
Message-ID: <407331.c2909435873@nixpkgs.nixlore.dev>
In-Reply-To: <407331@nixpkgs.nixlore.dev>
References: <407331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407331#issuecomment-2909435873
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build lomiri.lomiri-music-app lomiri.lomiri-music-app.passthru.tests

```
machine: (finished: Waiting for the screen to have pauseColor #FF00FF on it:, in 2.85 seconds)
machine: making screenshot /nix/store/8yf9c9bw8p222fhnmnp0snfyq96w6rh5-vm-test-run-lomiri-music-app-standalone/lomiri-music_playback.png
machine: (finished: making screenshot /nix/store/8yf9c9bw8p222fhnmnp0snfyq96w6rh5-vm-test-run-lomiri-music-app-standalone/lomiri-music_playback.png, in 0.10 seconds)
!!! Test "lomiri music plays music" failed with error: "startColor #00FFFF was present on the screen before we were expecting it to be!"
```

Haven't seen that one before… Let's see if it's a fluke. *Might* be that the current IceWM theme happens to display this colour in the usage graphs in the bottom right? Would be easy to change the button colour in that case, since it's just patched-in anyway.
