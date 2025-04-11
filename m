From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Fri, 11 Apr 2025 15:07:10 +0000
Message-ID: <392992.c2797181973@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2797181973
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue, even when building on unstable. I use i3 however.
```
eyjhb@chronos ~/p/n/nixpkgs (master)> HOME=/tmp ./result/bin/mumble
Dir didn't exist: /tmp/.local/share/data/Mumble
Successfully migrated data directory
<X>2025-04-11 17:05:29.560 PipeWire 1.4.1 from libpipewire-0.3.so
<D>2025-04-11 17:05:29.562 PulseAudio 17.0.0 from libpulse.so
<W>2025-04-11 17:05:29.566 Theme: "Mumble"
<W>2025-04-11 17:05:29.566 Style: "Lite"
<W>2025-04-11 17:05:29.566 --> qss: ":themes/Default/Lite.qss"
<W>2025-04-11 17:05:29.567 Locale is "en_DK" (System: "en_DK")
<W>2025-04-11 17:05:29.625 Database SQLite: "3.48.0"
<W>2025-04-11 17:05:29.643 Updating application palette
<W>2025-04-11 17:05:29.651 GlobalShortcutX: Using XI2 2.4
<W>2025-04-11 17:05:29.669 QMetaObject::connectSlotsByName: No matching signal for on_qtvUsers_customContextMenuRequested(QPoint,bool)
<W>2025-04-11 17:05:29.669 QMetaObject::connectSlotsByName: No matching signal for on_muteCuePopup_triggered()
<W>2025-04-11 17:05:29.734 SocketRPC: Removing old socket on "/run/user/1000/MumbleSocket"
<W>2025-04-11 17:05:29.735 AudioInput: Opus encoder set for high quality speech
<W>2025-04-11 17:05:29.735 AudioInput: 40000 bits/s, 48000 hz, 480 sample
<W>2025-04-11 17:05:29.740 AudioInput: Initialized mixer for 1 channel 48000 hz mic and 0 channel 48000 hz echo
<W>2025-04-11 17:05:29.742 AudioOutput: Initialized 2 channel 48000 hz mixer
<W>2025-04-11 17:05:29.753 AudioInput: Opus encoder set for high quality speech
<W>2025-04-11 17:05:29.753 AudioInput: 40000 bits/s, 48000 hz, 480 sample
<W>2025-04-11 17:05:29.757 AudioInput: Initialized mixer for 1 channel 48000 hz mic and 0 channel 48000 hz echo
<W>2025-04-11 17:05:29.758 AudioOutput: Initialized 2 channel 48000 hz mixer
<W>2025-04-11 17:05:29.764 AudioInput: Opus encoder set for high quality speech
<W>2025-04-11 17:05:29.764 AudioInput: 40000 bits/s, 48000 hz, 480 sample
<W>2025-04-11 17:05:29.767 AudioInput: Initialized mixer for 1 channel 48000 hz mic and 0 channel 48000 hz echo
<W>2025-04-11 17:05:29.769 AudioOutput: Initialized 2 channel 48000 hz mixer
fish: Job 1, 'HOME=/tmp ./result/bin/mumble' terminated by signal SIGKILL (Forced quit)
```
I'll try to dig a bit deeper. Do note, that I'm not having any state saved :)
