From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR crashes
Date: Sun, 16 Jun 2024 22:05:23 +0000
Message-ID: <276835.c2171904607@nixpkgs.nixlore.dev>
In-Reply-To: <276835@nixpkgs.nixlore.dev>
References: <276835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276835#issuecomment-2171904607
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, is this the coredump I left out?

```
Stack trace of thread 114156:
#0  0x00007f27a83230c8 n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so + 0x2450c8)
#1  0x00007f27a83386dd n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so + 0x25a6dd)
#2  0x00007f27a828d28c n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so + 0x1af28c)
#3  0x00007f27dc992c49 n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/libopenvr_api.so + 0x20c49)
#4  0x00005588cd3c533f n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrmonitor + 0x2ff33f)
#5  0x00005588cd3c5959 n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrmonitor + 0x2ff959)
#6  0x00005588cd2b454a n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrmonitor + 0x1ee54a)
#7  0x00005588cd2b4d20 n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrmonitor + 0x1eed20)
#8  0x00005588cd2b4e55 n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrmonitor + 0x1eee55)
#9  0x00005588cd2fb98b n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrmonitor + 0x23598b)
#10 0x00005588cd1b11a9 n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrmonitor + 0xeb1a9)
#11 0x00007f27dc2bf36e n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/qt/lib/libQt5Core.so.5 + 0x2bf36e)
#12 0x00007f27dc2cc65b n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/qt/lib/libQt5Core.so.5 + 0x2cc65b)
#13 0x00007f27dad554dc n/a (/home/user/home/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/qt/lib/libQt5Widgets.so.5 + 0x1554dc)
#14 0x0000000000000000 n/a (n/a + 0x0)
ELF object binary architecture: AMD x86-64
```

Yeah it's an OG Vive. Can't imagine it's a hardware issue since it's just been in the closet since the last time I used it, but not sure what else could be the cause.
