From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lan-mouse: No desktop file
Date: Wed, 21 May 2025 01:35:59 +0000
Message-ID: <408998.c2896209566@nixpkgs.nixlore.dev>
In-Reply-To: <408998@nixpkgs.nixlore.dev>
References: <408998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408998#issuecomment-2896209566
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PedroHLC Do we need this code?

```sh
wrapProgram "$out/bin/lan-mouse" \
      --set GDK_PIXBUF_MODULE_FILE ${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
```

I'm unsure if this code is general enough since it hardcodes a specific software version (2.10.0).
