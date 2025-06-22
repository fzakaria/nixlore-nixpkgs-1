From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: 1.4.3 -> 1.5.0
Date: Sun, 22 Jun 2025 21:20:56 +0000
Message-ID: <419099.c2994457782@nixpkgs.nixlore.dev>
In-Reply-To: <419099@nixpkgs.nixlore.dev>
References: <419099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419099#issuecomment-2994457782
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running, the following logs appear
```
Error loading preset image /be/alexandervanhee/gradia/images/preset1.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
Error loading preset image /be/alexandervanhee/gradia/images/preset2.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
Error loading preset image /be/alexandervanhee/gradia/images/preset3.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
Error loading preset image /be/alexandervanhee/gradia/images/preset4.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
Error loading preset image /be/alexandervanhee/gradia/images/preset5.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
Error loading preset image /be/alexandervanhee/gradia/images/preset6.avif: gdk-pixbuf-error-quark: Unrecognized image file format (3)
```

The preset-chooser is not showing the presets (even if they work; you can select them blindly and they're then applied)

## Nixpkgs

![Bildschirmfoto vom 2025-06-22 23-17-56](https://github.com/user-attachments/assets/de0299c2-51c5-4f0c-b421-9aeffda6ef49)

## Flatpak

![Bildschirmfoto vom 2025-06-27 19-14-52](https://github.com/user-attachments/assets/aee77964-2720-4342-b70a-83f53e7cca90)
