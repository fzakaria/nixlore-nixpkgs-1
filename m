From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcaselector: add missing wrapGAppsHook
Date: Tue, 16 Jan 2024 16:15:43 +0000
Message-ID: <280536.c1894066038@nixpkgs.nixlore.dev>
In-Reply-To: <280536@nixpkgs.nixlore.dev>
References: <280536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280536#issuecomment-1894066038
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd. It definitely crashes on my machine with:

```
(java:11301): GLib-GIO-ERROR **: 17:06:22.052: No GSettings schemas are installed on the system
```

I recently switched from xmonad and hadsome issues with xdg portal, so maybe the issue is on my side.
