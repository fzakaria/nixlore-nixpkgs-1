From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: do not force wayland platform in gappsWrapperArgs
Date: Thu, 03 Oct 2024 15:47:54 +0000
Message-ID: <346189.c2391757256@nixpkgs.nixlore.dev>
In-Reply-To: <346189@nixpkgs.nixlore.dev>
References: <346189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391757256
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
DISPLAY=:0 NIXOS_OZONE_WL= WAYLAND_DISPLAY= nix run github:nixos/nixpkgs/refs/pull/346189/merge#wire-desktop
```

so this works perfectly fine for me. it also changes resolution in comparison to the wayland version. I don't know what is different between our environments.
