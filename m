From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord crashes after some time - GPU process exited unexpectedly: exit_code=134
Date: Tue, 16 Apr 2024 05:03:33 +0000
Message-ID: <304214.c2058233088@nixpkgs.nixlore.dev>
In-Reply-To: <304214@nixpkgs.nixlore.dev>
References: <304214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304214#issuecomment-2058233088
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like something wrong with mesa drivers or the X11 server that is running but I'm not sure as I cannot reproduce the issue : 
```
DRI driver not from this Mesa build ('23.1.9' vs '24.0.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.3')
failed to bind extensions
[29180:0415/094123.858627:ERROR:x11_software_bitmap_presenter.cc(141)] XGetWindowAttributes failed for window 44040197
```
