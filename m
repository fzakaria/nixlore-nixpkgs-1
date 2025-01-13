From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.8.0 -> 0.9.1
Date: Mon, 13 Jan 2025 19:34:23 +0000
Message-ID: <372508.c2588024805@nixpkgs.nixlore.dev>
In-Reply-To: <372508@nixpkgs.nixlore.dev>
References: <372508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372508#issuecomment-2588024805
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay! I've tested this in 4 DAW's (bespoke synth, reaper, ardour, and bitwig) as well as the standalone version. Here are some notes:

- lv2 seems to fail to load everywhere
- reaper cannot load any version (no idea why, probably be reaper's fault)
- bespoke cannot load the vst3 fx version
- making a basic patch in vst3 version in bitwig has a crash when editing text (I'd guess this isn't plugdata's fault).

| plugdata lv2 (instrument) | plugdata lv2 (fx) |
| --- | --- |
| ![image](https://github.com/user-attachments/assets/53ed56cc-7d46-468d-a791-dab4969c698a) | ![image](https://github.com/user-attachments/assets/c8dafa1b-29cb-41e7-9dae-ab43d2fbff2b) |

If you can figure out why lv2 isn't working, that would be great. Otherwise, this is looking good!
