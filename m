From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openterface-qt
Date: Sat, 12 Dec 2026 13:18:28 +0000
Message-ID: <601342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601342
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce
```console
$ nix build github:NixOS/nixpkgs/66c57d832198#openterface-qt
````

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356518896

### Relevant log output
```console
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DHAVE_LIBUDEV -DHAVE_GSTREAMER -DHAVE_FFMPEG -DHAVE_LIBJPEG_TURBO -DHAVE_LIBUSB -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_SVGWIDGETS_LIB -DQT_OPENGLWIDGETS_LIB -DQT_WIDGETS_LIB -DQT_SVG_LIB -DQT_OPENGL_LIB -DQT_GUI_LIB -DQT_HTTPSERVER_LIB -DQT_WEBSOCKETS_LIB -DQT_NETWORK_LIB -DQT_SERIALPORT_LIB -DQT_CONCURRENT_LIB -DQT_XML_LIB -DQT_DBUS_LIB -DQT_CORE_LIB -I. -I. -Iai/bios_focus_detector -I/usr/include -I/nix/store/v75fd779va8xkqpsbnc7zghcrjnxnifi-systemd-minimal-libs-262.2-dev/include -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include -I/nix/store/zmn26f53mcqvrfdwyxxd0in4mrxbsi0j-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/glib-2.0/include -I/nix/store/w0yw52rraq5cgngay6xwiikf2iq0rvcn-gstreamer-1.28.9-dev/include/gstreamer-1.0 -I/nix/store/h1jw1mgjp9h4pfpbppd7afdm66rri1qr-gst-plugins-base-1.28.9-dev/include/gstreamer-1.0 -I/nix/store/764mqhjqpfdnp6d1qi2pbb0g3gwl6k5s-ffmpeg-9.0.2-dev/include -I/nix/store/gv71vkp0cfg66n9hqdjs9pz0n0avfnfc-libjpeg-turbo-3.2.1-dev/include -I/nix/store/qpaaxwvaxqfbcn1172jlc39yhxk6yg7w-libusb-1.0.30-dev/include/libusb-1.0 -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtGui/6.12.1 -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtGui/6.12.1/QtGui -I/nix/store/49mnpkdb0ms3rxsfwrjz5irmrh2f5biw-qtmultimedia-6.12.1/include/QtMultimediaWidgets -I/nix/store/49mnpkdb0ms3rxsfwrjz5irmrh2f5biw-qtmultimedia-6.12.1/include/QtMultimedia -I/nix/store/h5wl95pmyj2jah2ml7sbcma6cyappnjk-qtsvg-6.12.1/include/QtSvgWidgets -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtOpenGLWidgets -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtWidgets -I/nix/store/h5wl95pmyj2jah2ml7sbcma6cyappnjk-qtsvg-6.12.1/include/QtSvg -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtOpenGL -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtGui -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/6.12.1 -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/6.12.1/QtCore -I/nix/store/ncmr9zn2mfxsdh3vx91iy68afmsxmj4y-qthttpserver-6.12.1/include/QtHttpServer -I/nix/store/9lbniacdqgamb154azxjpw5xyvq1f77i-qtwebsockets-6.12.1/include/QtWebSockets -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtNetwork -I/nix/store/4ayk8bvpi3jghw7ad3kk6mjxff1yvh8g-qtserialport-6.12.1/include/QtSerialPort -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtConcurrent -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtXml -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtDBus -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore -Imoc -I. -I/nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/mkspecs/linux-g++ -o obj/FirmwareNetworkClient.o video/firmware/FirmwareNetworkClient.cpp
video/firmware/FirmwareNetworkClient.cpp: In static member function 'static QString FirmwareNetworkClient::pickFirmwareFileNameFromIndex(const QString&, VideoChipType)':
video/firmware/FirmwareNetworkClient.cpp:231:34: error: call of overloaded 'append(<brace-enclosed initializer list>)' is ambiguous
  231 |                 candidates.append({ QStringLiteral("0"), parts[0], {} });
      |                 ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  • there are 4 candidates
In file included from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qobject.h:14,
                 from /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/QObject:1,
                 from video/firmware/../videohid.h:4,
                 from video/firmware/FirmwareNetworkClient.cpp:13:
    • candidate 1: 'void QList<T>::append(parameter_type) [with T = FirmwareNetworkClient::pickFirmwareFileNameFromIndex(const QString&, VideoChipType)::Candidate; parameter_type = const FirmwareNetworkClient::pickFirmwareFileNameFromIndex(const QString&, VideoChipType)::Candidate&]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:531:10:
        531 |     void append(parameter_type t) { emplaceBack(t); }
            |          ^~~~~~
    • candidate 2: 'void QList<T>::append(rvalue_ref) [with T = FirmwareNetworkClient::pickFirmwareFileNameFromIndex(const QString&, VideoChipType)::Candidate; rvalue_ref = FirmwareNetworkClient::pickFirmwareFileNameFromIndex(const QString&, VideoChipType)::Candidate&&]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:533:10:
        533 |     void append(rvalue_ref t)
            |          ^~~~~~
    • candidate 3: 'void QList<T>::append(const QList<T>&) [with T = FirmwareNetworkClient::pickFirmwareFileNameFromIndex(const QString&, VideoChipType)::Candidate]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:541:10:
        541 |     void append(const QList<T> &l)
            |          ^~~~~~
    • candidate 4: 'void QList<T>::append(QList<T>&&) [with T = FirmwareNetworkClient::pickFirmwareFileNameFromIndex(const QString&, VideoChipType)::Candidate]'
      /nix/store/44dmyz96ha7sdj8rvphjvaky701h087p-qtbase-6.12.1/include/QtCore/qlist.h:934:13:
        934 | inline void QList<T>::append(QList<T> &&other)
            |             ^~~~~~~~
make: *** [Makefile:4097: obj/FirmwareNetworkClient.o] Error 1
make: *** Waiting for unfinished jobs....
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11-dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/8sdjcxg90i7mb7zid1kgszrqg0pd5niv-nixos-26.11-2026-12-03`

### Notify maintainers

@wlcx

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601342
