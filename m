From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: 2.5.1 -> 3.0.0
Date: Sat, 25 Jan 2025 19:49:17 +0000
Message-ID: <375052.c2614079914@nixpkgs.nixlore.dev>
In-Reply-To: <375052@nixpkgs.nixlore.dev>
References: <375052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375052#issuecomment-2614079914
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it looks building with EGL-enabled VTK still produced a headless build as before. A bit strangely, both this f3d and the one built with the default VTK produce the following:

```
$ f3d --list-rendering-backends
Rendering backends:
cocoa: unavailable
egl: unavailable
glx: unavailable
osmesa: unavailable
wgl: unavailable
```

Haven't tested the headless f3d further as I don't use it currently, but non-headless f3d does start its GUI fine, so I'm fine with merging as-is for now.
