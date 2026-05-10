From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sun, 10 May 2026 08:45:13 +0000
Message-ID: <371556.c4414868727@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4414868727
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the quick answer @NeverBehave
Yes I did that of course. the commands above shows `^C`, but that is after a while.

I tried x11 as well but I get a different behaviour:
https://github.com/user-attachments/assets/413d019e-eee9-4b78-b263-32914db503bc
```bash
$ pgrep wifiman -a; echo; GDK_BACKEND=x11 ./result/bin/wifiman-desktop
47192 /var/lib/wifiman/wifiman-desktopd

Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2532x1412 at position (1280, 355)
Failed to create GBM buffer of size 2532x1412: Invalid argument
```
