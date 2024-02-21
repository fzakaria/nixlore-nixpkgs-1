From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add deps for wayland support
Date: Wed, 21 Feb 2024 05:46:38 +0000
Message-ID: <290320.c1955939002@nixpkgs.nixlore.dev>
In-Reply-To: <290320@nixpkgs.nixlore.dev>
References: <290320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290320#issuecomment-1955939002
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this was already supported, but apparently not :shrug: 

```
$ QT_QPA_PLATFORM=wayland rpcs3
Debugger: 0
Failed to set RLIMIT_MEMLOCK size to 2 GiB. Try to update your system configuration.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: vkkhrdisplay, eglfs, minimal, minimalegl, offscreen, linuxfb, vnc, xcb.

Aborted (core dumped)
```

lgtm assuming ofborg completes
