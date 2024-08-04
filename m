From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5's udev rule contains deprecated key "SYSFS"
Date: Sun, 04 Aug 2024 19:04:14 +0000
Message-ID: <332307.c2267638057@nixpkgs.nixlore.dev>
In-Reply-To: <332307@nixpkgs.nixlore.dev>
References: <332307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332307#issuecomment-2267638057
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your quick reply !

In fact, I noticed that when I run `scanimage -L`, my scanner isn't detected. However, running the same command with sudo works. I suspect that there might be something wrong with the udev file, I filed the bug report when I saw that it's not recognizing the SYSFS key.

Is it expected for `scanimage -L` to only work when run as root or is it somehow related to this issue ?

Thanks :)
