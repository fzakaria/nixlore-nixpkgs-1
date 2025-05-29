From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: not wrapped properly
Date: Thu, 29 May 2025 21:09:14 +0000
Message-ID: <412175.c2920589713@nixpkgs.nixlore.dev>
In-Reply-To: <412175@nixpkgs.nixlore.dev>
References: <412175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412175#issuecomment-2920589713
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the execve:

```strace
execve("/nix/store/4m97lbq4qnmrdyxhh2p6lxhgz6fcxfiy-vivaldi-7.4.3684.38/bin/.vivaldi-wrapped", ["vivaldi", "${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto", "--enable-features=WaylandWindowDecorations", "--enable-wayland-ime=true}}"], [ ... ])
```
