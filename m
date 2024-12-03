From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-qt: fix caps lock warning
Date: Tue, 03 Dec 2024 05:29:53 +0000
Message-ID: <355267.c2513593004@nixpkgs.nixlore.dev>
In-Reply-To: <355267@nixpkgs.nixlore.dev>
References: <355267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355267#issuecomment-2513593004
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested with typing `GETPIN` in `--debug` mode, it used to output

```
CapsLockWatcher was compiled without support for unix
Checking for Caps Lock not possible on unsupported platform: "wayland"
```

but now this isn't reported anymore. Caps lock works both before and after the fix, but no signs to show it is enabled (I'm not sure if this is the correct behavior or not).

I'm using Hyprland 0.45.0
