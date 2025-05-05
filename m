From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp3: crashes when switching to `Legacy` icon theme
Date: Mon, 05 May 2025 07:32:49 +0000
Message-ID: <404299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404299
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I was just trying all the options in the new first start screen for GIMP, when I noticed I can get it to crash consistently if I try to switch to the `Legacy` icon theme

### Steps to reproduce

1. start gimp
2. in the first start screen, go to `Personalize`
3. in the `Icon theme` dropdown menu, choose `Legacy`

### Expected behaviour

switch to the `Legacy` icon pack

### Screenshots

![crash window](https://github.com/user-attachments/assets/0f06abe7-322f-4e9b-aba0-95433105c78c)

### Relevant log output
```console
<!-- Copy-paste this whole debug data to report to developers -->



GNU Image Manipulation Program version 3.0.2
git-describe: GIMP_3_0_2
Build: unknown rev 0 for linux
# C compiler #
gcc-14.2.1.20250322
# Libraries #
using babl version 0.1.112 (compiled against version 0.1.112)
using GEGL version 0.4.58 (compiled against version 0.4.58)
using GLib version 2.82.5 (compiled against version 2.82.5)
using GdkPixbuf version 2.42.12 (compiled against version 2.42.12)
using GTK+ version 3.24.49 (compiled against version 3.24.49)
using Pango version 1.56.2 (compiled against version 1.56.2)
using Fontconfig version 2.16.0 (compiled against version 2.16.0)
using Cairo version 1.18.2 (compiled against version 1.18.2)
using gexiv2 version 0.14.3 (compiled against version 0.14.3)
using exiv2 version 0.28.5


> fatal error: Aborted

Stack trace:

/nix/store/lxxh9y3iz8mciq0fai7m4qd0in3wkbma-gimp-3.0.2/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4ba) [0x7c13815c1dfa]
/run/current-system/sw/bin/gimp-3.0() [0x6917ee]
/run/current-system/sw/bin/gimp-3.0() [0x691e3a]
/run/current-system/sw/bin/gimp-3.0() [0x694d79]
/nix/store/vbrdc5wgzn0w1zdp10xd2favkjn5fk7y-glibc-2.40-66/lib/libc.so.6(+0x41470) [0x7c137f841470]
/nix/store/vbrdc5wgzn0w1zdp10xd2favkjn5fk7y-glibc-2.40-66/lib/libc.so.6(+0x99cdc) [0x7c137f899cdc]
/nix/store/vbrdc5wgzn0w1zdp10xd2favkjn5fk7y-glibc-2.40-66/lib/libc.so.6(gsignal+0x16) [0x7c137f8413c6]
/nix/store/vbrdc5wgzn0w1zdp10xd2favkjn5fk7y-glibc-2.40-66/lib/libc.so.6(abort+0xd7) [0x7c137f82893a]
/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/libglib-2.0.so.0(+0x240c5) [0x7c1380f7e0c5]
/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/libglib-2.0.so.0(g_assertion_message_error+0xb1) [0x7c1380fecd31]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x4206a0) [0x7c13802206a0]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x420ba7) [0x7c1380220ba7]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x420ece) [0x7c1380220ece]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x435aab) [0x7c1380235aab]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x436283) [0x7c1380236283]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x502420) [0x7c1380302420]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x331db3) [0x7c1380131db3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x31dfc9) [0x7c138011dfc9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x502420) [0x7c1380302420]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x4822e9) [0x7c13802822e9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x326933) [0x7c1380126933]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x482113) [0x7c1380282113]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x502420) [0x7c1380302420]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x493f59) [0x7c1380293f59]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x492c93) [0x7c1380292c93]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x323bdf) [0x7c1380123bdf]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x37b053) [0x7c138017b053]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380244) [0x7c1380180244]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x322fb3) [0x7c1380122fb3]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5011f9) [0x7c13803011f9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x59) [0x7c1380301cd9]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5d0882) [0x7c13803d0882]
/nix/store/3a9adsqp2manm80f0haaz45p35jmdmw5-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x3160ce) [0x7c13801160ce]
```
### Additional context

I don't actually need this, I was just trying everything new and I found a bug

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4-zen1, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source`

### Notify maintainers

@jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404299
