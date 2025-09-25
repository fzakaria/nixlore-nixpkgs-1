From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend/resume broken on NixOS 24.11 when using KVM
Date: Thu, 25 Sep 2025 07:12:11 +0000
Message-ID: <369376.c3332492804@nixpkgs.nixlore.dev>
In-Reply-To: <369376@nixpkgs.nixlore.dev>
References: <369376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369376#issuecomment-3332492804
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/drm/amd/-/issues/4531#note_3110510

Someone from AMD helped me diagnose a suspend failure which turned out to be a USB peripheral (mass storage) causing an immediate wake for some reason. They said of `SYSTEMD_SLEEP_FREEZE_USER_SESSIONS`, "Unless you really need this for some reason you should drop it.  This can lead to problems.".
