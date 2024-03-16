From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Sat, 16 Mar 2024 11:10:13 +0000
Message-ID: <296127.c2001951939@nixpkgs.nixlore.dev>
In-Reply-To: <296127@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#issuecomment-2001951939
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
```
Would be important to run it native on wayland if the env-variable (from the wiki) is set

---

```
      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
      --set-default ELECTRON_IS_DEV 0 \
```
I had to set (one or both) to use the right servers (prod) for the app
