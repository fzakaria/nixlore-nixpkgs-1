From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: 2.11.4 -> 2.11.5
Date: Thu, 01 May 2025 21:59:24 +0000
Message-ID: <403324.c2845872905@nixpkgs.nixlore.dev>
In-Reply-To: <403324@nixpkgs.nixlore.dev>
References: <403324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403324#issuecomment-2845872905
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Getting an error compared to last release:~

```
[version] Hypseus Singe: v2.11.5
[console] Setting alternate home dir: /home/keenan/.daphne
[console] Setting sound buffer size to 2048
2025-05-01 16:58:05.901 INFO  [231391] [reset_logfile@349] Version v2.11.5
2025-05-01 16:58:05.901 INFO  [231391] [reset_logfile@353] Command line: /nix/store/156misxb189bksqhbr28d7n7jmw1n2l7-hypseus-singe-2.11.5/bin/hypseus.bin singe vldp -framefile /home/keenan/.daphne/singe/johnnyrock/johnnyrock.txt -script /home/keenan/.daphne/singe/johnnyrock/johnnyrock.singe -homedir /home/keenan/.daphne -datadir /home/keenan/.daphne -fullscreen -sound_buffer 2048 -volume_nonvldp 5 -volume_vldp 20
2025-05-01 16:58:05.901 INFO  [231391] [reset_logfile@354] CPU : AMD || Mem : 63872 megs
2025-05-01 16:58:05.904 INFO  [231391] [reset_logfile@355] OS : Linux 6.14.4 || Video : Advanced Micro Devices, Inc. [AMD/ATI] Navi 31 [Radeon RX 7900 XT/7900 XTX/790
2025-05-01 16:58:06.277 INFO  [231391] [reset_logfile@356] RGB2YUV Function: C
2025-05-01 16:58:06.277 INFO  [231391] [reset_logfile@362] Line Blending Function: C
2025-05-01 16:58:06.277 INFO  [231391] [reset_logfile@369] Audio Mixing Function: C
2025-05-01 16:58:06.277 ERROR [231391] [video::load_one_bmp@833] Could not load bitmap: pics/time.bmp
2025-05-01 16:58:06.278 ERROR [231391] [printerror@55] Video initialization failed!
```

Edit: Resolved by cloning the `hypseus-singe` repo and copying the contents to `~/.daphne`
