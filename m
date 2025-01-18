From: "nikolaizombie1" <nikolaizombie1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: waytrogen
Date: Sat, 18 Jan 2025 20:44:04 +0000
Message-ID: <374777.c2599870228@nixpkgs.nixlore.dev>
In-Reply-To: <374777@nixpkgs.nixlore.dev>
References: <374777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374777#issuecomment-2599870228
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you can use install, I didn't know it was available on a nixpkg, thought it was only an AUR thing. Here is how I did the same thing on the AUR.
```bash
  install -Dm0755 -t "$pkgdir/usr/bin/" "target/release/$pkgname"
  install -Dm0644 -t "$pkgdir/usr/share/locale/en/LC_MESSAGES/" locales/en/LC_MESSAGES/waytrogen.mo
  install -Dm0644 -t "$pkgdir/usr/share/locale/es/LC_MESSAGES/" locales/es/LC_MESSAGES/waytrogen.mo
  install -Dm0644 -t "$pkgdir/usr/share/glib-2.0/schemas/" org.Waytrogen.Waytrogen.gschema.xml
  install -Dm0644 -t "$pkgdir/usr/share/applications/" waytrogen.desktop
  mv README-Assets/WaytrogenLogo.svg README-Assets/waytrogen.svg
  install -Dm0644 -t "$pkgdir/usr/share/icons/hicolor/scalable/apps/" README-Assets/waytrogen.svg
```
