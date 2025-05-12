From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlogo: 6.1.1 -> 6.4.0
Date: Mon, 12 May 2025 08:52:27 +0000
Message-ID: <406370.c2871577576@nixpkgs.nixlore.dev>
In-Reply-To: <406370@nixpkgs.nixlore.dev>
References: <406370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406370#issuecomment-2871577576
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`netlogo` seems to start fine and `netlogo somemodel.nlogo` also works. What does not work is running `netlogo` and then trying to load a model file via `File → Open`? I get a fatal error that kills the application; stdout/stderror is

```
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=on -Dswing.aatext=true
May 12, 2025 10:45:12 AM java.util.prefs.FileSystemPreferences$1 run
INFO: Created user preferences directory.

(java:3142837): GLib-GIO-ERROR **: 10:47:12.512: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

May be that that's a problem with my system? If you tested this and it works fine on your end, then LGTM, I guess
