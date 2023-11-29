From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Wed, 29 Nov 2023 16:04:42 +0000
Message-ID: <270664.c1832202819@nixpkgs.nixlore.dev>
In-Reply-To: <270664@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#issuecomment-1832202819
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping it with `ozone-platform=wayland` , also didn't work

```nix
wrapProgram $out/bin/${pname} \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}"
```
