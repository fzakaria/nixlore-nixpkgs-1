From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-information: init at 0.4.2
Date: Tue, 02 Apr 2024 04:15:46 +0000
Message-ID: <300703.c2031040758@nixpkgs.nixlore.dev>
In-Reply-To: <300703@nixpkgs.nixlore.dev>
References: <300703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300703#issuecomment-2031040758
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested

```
=> cargo-info info libadwaita
    Updating crates.io index
  Downloaded libadwaita v0.6.0
  Downloaded 1 crate (108.1 KB) in 2.62s
libadwaita #gtk4-rs #gnome #adwaita #GUI
Rust bindings for libadwaita
version: 0.6.0
license: MIT
rust-version: unknown
documentation: https://world.pages.gitlab.gnome.org/Rust/libadwaita-rs/stable/latest/docs/libadwaita
homepage: https://world.pages.gitlab.gnome.org/Rust/libadwaita-rs/
repository: https://gitlab.gnome.org/World/Rust/libadwaita-rs
features:
  gtk_v4_10 = [gtk_v4_8]
  gtk_v4_8  = [gtk_v4_6]
  gtk_v4_6  = [gtk_v4_4]
  gtk_v4_4  = [gtk_v4_2]
  gtk_v4_2  = []
  gtk_v4_12 = [gtk_v4_10]
  v1_1      = [ffi/v1_1]
  v1_2      = [v1_1, ffi/v1_2]
  v1_3      = [v1_2, ffi/v1_3]
  v1_4      = [v1_3, ffi/v1_4]
  v1_5      = [v1_4, ffi/v1_5]
dependencies:
  libadwaita-sys@0.6
  gdk4@0.8
  gdk-pixbuf@0.19
  gio@0.19
  glib@0.19
  gtk4@0.8
  libc@0.2
  pango@0.19
```
