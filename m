From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRCT2 0.4.11 can't play the new title screen music
Date: Wed, 11 Dec 2024 18:29:39 +0000
Message-ID: <315875.c2536816466@nixpkgs.nixlore.dev>
In-Reply-To: <315875@nixpkgs.nixlore.dev>
References: <315875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315875#issuecomment-2536816466
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still broken now with OpenRCT2 `0.4.15`.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
```
Game's console output while sitting on the title screen
It's all in red.
```
[openrct2.music.acid] Object not found.
[openrct2.music.blizzard] Object not found.
[openrct2.music.dodgems] Object not found.
[openrct2.music.extraterrestrial] Object not found.
[openrct2.music.galaxy] Object not found.
[openrct2.music.prehistoric] Object not found.
Unable to load park: Enox _ Manticore_007.park
Load Park Command (command 0) failed with error: Failed to load: "Enox _ Manticore_007.park" for the title sequence.
  Skipping to the next load command.
[openrct2.music.acid] Object not found.
[openrct2.music.blizzard] Object not found.
[openrct2.music.dodgems] Object not found.
[openrct2.music.extraterrestrial] Object not found.
[openrct2.music.galaxy] Object not found.
[openrct2.music.prehistoric] Object not found.
Unable to load park: Enox _ Manticore_007.park
Load Park Command (command 7) failed with error: Failed to load: "Enox _ Manticore_007.park" for the title sequence.
  Skipping to the next load command.
[openrct2.music.fairground2] Object not found.
Unable to load park: Lurker.park
Load Park Command (command 17) failed with error: Failed to load: "Lurker.park" for the title sequence.
  Skipping to the next load command.
[openrct2.music.acid] Object not found.
[openrct2.music.dodgems] Object not found.
[openrct2.music.galaxy] Object not found.
[openrct2.music.blizzard] Object not found.
[openrct2.music.extraterrestrial] Object not found.
[openrct2.music.prehistoric] Object not found.
Unable to load park: D4rkRaid3r.park
Load Park Command (command 47) failed with error: Failed to load: "D4rkRaid3r.park" for the title sequence.
  Skipping to the next load command.
```
And then it repeats.
