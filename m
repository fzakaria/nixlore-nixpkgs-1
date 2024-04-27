From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.10.0 -> 6.11.1
Date: Sat, 27 Apr 2024 19:09:41 +0000
Message-ID: <307073.c2081154625@nixpkgs.nixlore.dev>
In-Reply-To: <307073@nixpkgs.nixlore.dev>
References: <307073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307073#issuecomment-2081154625
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm.

These are the logs around when I open the New Project window:
```
Error: Failed to open Wayland display, fallback to X11. WAYLAND_DISPLAY='wayland-1' DISPLAY=':0'
Apr 27, 2024 7:06:18 PM java.util.prefs.FileSystemPreferences checkLockFile0ErrorCode
WARNING: Could not lock System prefs. Unix error code 32679.
Apr 27, 2024 7:06:18 PM java.util.prefs.FileSystemPreferences syncWorld
WARNING: Couldn't flush system prefs: java.util.prefs.BackingStoreException: Couldn't get file lock.
Apr 27, 2024 7:06:48 PM java.util.prefs.FileSystemPreferences checkLockFile0ErrorCode
WARNING: Could not lock System prefs. Unix error code 32679.
Apr 27, 2024 7:06:48 PM java.util.prefs.FileSystemPreferences syncWorld
WARNING: Couldn't flush system prefs: java.util.prefs.BackingStoreException: Couldn't get file lock.
Apr 27, 2024 7:07:18 PM java.util.prefs.FileSystemPreferences checkLockFile0ErrorCode
WARNING: Could not lock System prefs. Unix error code 32679.
Apr 27, 2024 7:07:18 PM java.util.prefs.FileSystemPreferences syncWorld
WARNING: Couldn't flush system prefs: java.util.prefs.BackingStoreException: Couldn't get file lock.
```

Do you also see these repeating messages?

Is your system wayland or xorg? I tried forcing xwayland and got the same result, a white screen, but if I click randomly, it seems to open links, which is pretty interesting.
