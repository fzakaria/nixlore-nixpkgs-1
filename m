From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.opencv: fixed build
Date: Tue, 05 Mar 2024 21:31:58 +0000
Message-ID: <293081.r1918173381@nixpkgs.nixlore.dev>
In-Reply-To: <293081@nixpkgs.nixlore.dev>
References: <293081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293081#pullrequestreview-1918173381
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It builds, but something is still missing:
```
ocv_display(faces)
Error: OpenCV(4.9.0) /build/source/modules/highgui/src/window.cpp:1255: error: (-2:Unspecified error) The function is not implemented. Rebuild the library with Windows, GTK+ 2.x or Cocoa support. If you are on Ubuntu or Debian, install libgtk2.0-dev and pkg-config, then re-run cmake or configure script in function 'cvNamedWindow'
```

In addition, native and buildInputs should be split correctly.
