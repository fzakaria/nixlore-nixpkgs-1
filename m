From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: 2.11.3 -> 2.11.4
Date: Wed, 23 Apr 2025 21:32:14 +0000
Message-ID: <401158.r2788727576@nixpkgs.nixlore.dev>
In-Reply-To: <401158@nixpkgs.nixlore.dev>
References: <401158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401158#pullrequestreview-2788727576
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[version] Hypseus Singe: v2.11.4
[console] Setting alternate home dir: /home/keenan/.daphne
[console] Setting sound buffer size to 2048
2025-04-23 16:31:18.225 INFO  [79999] [reset_logfile@349] Version v2.11.4
2025-04-23 16:31:18.225 INFO  [79999] [reset_logfile@353] Command line: /nix/store/w10blshzlbf0r1w8kqqjym39rji2h7w5-hypseus-singe-2.11.4/bin/hypseus.bin singe vldp -framefile /home/keenan/.daphne/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.daphne/singe/johnnyrock/johnnyrock.singe -homedir /home/keenan/.daphne -datadir /home/keenan/.daphne -fullscreen -sound_buffer 2048 -volume_nonvldp 5 -volume_vldp 20
2025-04-23 16:31:18.225 INFO  [79999] [reset_logfile@354] CPU : AMD || Mem : 63872 megs
2025-04-23 16:31:18.228 INFO  [79999] [reset_logfile@355] OS : Linux 6.14 || Video : Advanced Micro Devices, Inc. [AMD/ATI] Navi 31 [Radeon RX 7900 XT/7900 XTX/790
2025-04-23 16:31:18.681 INFO  [79999] [reset_logfile@356] RGB2YUV Function: C
2025-04-23 16:31:18.681 INFO  [79999] [reset_logfile@362] Line Blending Function: C
2025-04-23 16:31:18.681 INFO  [79999] [reset_logfile@369] Audio Mixing Function: C
2025-04-23 16:31:19.246 INFO  [79999] [SDL_input_init@548] No joysticks detected
2025-04-23 16:31:19.246 WARN  [79999] [CFG_Keys@354] hypinput.ini not found, using defaults
2025-04-23 16:31:22.031 INFO  [79999] [video::notify_stats@2203] Viewport Stats:|w:640x480|v:640x480|o:320x240|l:2560x1440|o
2025-04-23 16:31:23.033 INFO  [79999] [ldp_vldp::read_frame_conversions@1030] Framefile parse succeeded. Video/Audio directory is: /home/keenan/.daphne/singe/johnnyrock/./
2025-04-23 16:31:23.054 INFO  [79999] [printline@95] Starting Singe version: 1.90.1
2025-04-23 16:31:23.105 INFO  [79999] [printline@95] SINGE: Singe version compatible with ratio adjustment.
2025-04-23 16:31:23.298 INFO  [79999] [video::notify_stats@2203] Viewport Stats:|w:640x480|v:720x480|o:360x240|l:2560x1440|o
2025-04-23 16:31:26.064 INFO  [79999] [printline@95] SINGE: Playing CDROM version 1.0b
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401158`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hypseus-singe

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
