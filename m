From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Tue, 21 May 2024 22:25:01 +0000
Message-ID: <309075.c2123534715@nixpkgs.nixlore.dev>
In-Reply-To: <309075@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#issuecomment-2123534715
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it just crashed again, this time it wasn't obviously in connection to some action i did. 
```
May 22 00:14:44 gravitas kernel: nouveau 0000:01:00.0: fifo: SCHED_ERROR 0a [CTXSW_TIMEOUT]
May 22 00:14:44 gravitas kernel: nouveau 0000:01:00.0: fifo:000000:0003:[.Hyprland-wrapp[6875]] rc scheduled
May 22 00:14:44 gravitas kernel: nouveau 0000:01:00.0: fifo:000000: rc scheduled
May 22 00:14:44 gravitas kernel: nouveau 0000:01:00.0: fifo:000000:0003:0003:[.Hyprland-wrapp[6875]] errored - disabling channel
May 22 00:14:44 gravitas kernel: nouveau 0000:01:00.0: .Hyprland-wrapp[6875]: channel 3 killed!
May 22 00:14:44 gravitas systemd[1]: Started Process Core Dump (PID 8056/UID 0).
```
The issue with the cursor hotspot is fixed though.
