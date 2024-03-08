From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alsa-ucm-conf` refers to `/bin/rm` and `/bin/mkdir`
Date: Fri, 08 Mar 2024 08:10:05 +0000
Message-ID: <294170.c1985233984@nixpkgs.nixlore.dev>
In-Reply-To: <294170@nixpkgs.nixlore.dev>
References: <294170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294170#issuecomment-1985233984
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to reproduce this. For me, it returns this successfully:
```
Found hardware: "HDA-Intel" "Nvidia GPU 9a HDMI/DP" "HDA:10de009a,38424897,00100100" "0x3842" "0x4897"
Hardware is initialized using a generic method
Found hardware: "USB-Audio" "USB Mixer" "USB0d8c:0005" "" ""
Hardware is initialized using a generic method
Found hardware: "HDA-Intel" "Realtek ALC1220" "HDA:10ec1220,1458a0c3,00100101" "0x1458" "0xa0c3"
Hardware is initialized using a generic method
Found hardware: "USB-Audio" "USB Mixer" "USB046d:0826" "" ""
Hardware is initialized using a generic method
```
It might be an issue with your nixos setup. Could you provide the error that it returns?
