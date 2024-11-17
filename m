From: "gitmeED331" <gitmeED331@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Client: Needing rewrapping with wrapQtAppsHook
Date: Sun, 17 Nov 2024 20:23:12 +0000
Message-ID: <310505.c2481538339@nixpkgs.nixlore.dev>
In-Reply-To: <310505@nixpkgs.nixlore.dev>
References: <310505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310505#issuecomment-2481538339
X-GitHub-Login: gitmeED331
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue:

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin " xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.
```

I have Qt6 and Qt5compat installed

and I have `QT_QPA_PLATFORM = "wayland; xcb";` set
