From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Fri, 06 Jun 2025 09:08:55 +0000
Message-ID: <410800.c2948596705@nixpkgs.nixlore.dev>
In-Reply-To: <410800@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#issuecomment-2948596705
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get these logs, but it seems to work perfectly, though I haven't tested OLA. @aroffringa is this normal?
```
common/network/TCPSocket.cpp:158: connect(127.0.0.1:9010): Connection refused
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM pulse
Could not open alsa device: beat finder is not working.
ola/AutoStart.cpp:118: Failed to exec: No such file or directory
common/network/TCPSocket.cpp:158: connect(127.0.0.1:9010): Connection refused
DMX device threw exception: Setup of OLA client failed
No DMX device found, switching to dummy output.
```
