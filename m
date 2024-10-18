From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder: fails to record
Date: Fri, 18 Oct 2024 23:59:06 +0000
Message-ID: <349648.c2423387139@nixpkgs.nixlore.dev>
In-Reply-To: <349648@nixpkgs.nixlore.dev>
References: <349648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349648#issuecomment-2423387139
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, we're good now on 4.2.3. I'll get a PR opened up. Thanks for responding so quickly!

```
┌───────────────────>
│keenan in ~
❄️ zsh ›
└─>gpu-screen-recorder -w DP-1 -c mkv -q ultra -f 60 -fm cfr -k av1 -ac opus -r 90 -v no -a DAC/alsa_output.usb-Schiit_Audio_Schiit_Modi_-00.analog-stereo.monitor -a Game/Game.monitor -a mono-microphone -a Voice/Voice.monitor -a Music/Music.monitor -o /home/keenan/Videos
amdgpu: amdgpu_cs_ctx_create2 failed. (-13)
gsr info: gsr_kms_client_init: gsr-kms-server is not installed in the same directory as gpu-screen-recorder (/nix/store/zb48miplkrs59cv732ixkrx1rwhhf8ra-gpu-screen-recorder-4.2.3/bin/.wrapped/gsr-kms-server not found), looking for gsr-kms-server in PATH instead
gsr info: gsr_kms_client_init: setting up connection to /run/wrappers/bin/gsr-kms-server
gsr info: gsr_kms_client_init: waiting for server to connect
kms server info: connecting to the client
gsr info: gsr_kms_client_init: server connected
gsr info: replacing file-backed unix domain socket with socketpair
kms server info: connected to the client
gsr info: using socketpair
[av1_vaapi @ 0x23efd840] ignoring invalid SAR: 0/0
/home/keenan/Videos/Replay_2024-10-18_18-57-08.mkv
```
