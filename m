From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cataclysm-dda:_0.G_=E2=86=92_0.H,_clean_up_buil?= =?utf-8?q?dInputs,_fix_curses_build?=
Date: Sun, 12 Jan 2025 16:48:09 +0000
Message-ID: <353372.c2585830713@nixpkgs.nixlore.dev>
In-Reply-To: <353372@nixpkgs.nixlore.dev>
References: <353372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353372#issuecomment-2585830713
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails (on staging-next): https://paste.fliegendewurst.eu/XYmRhb.log
```
In file included from src/third-party/flatbuffers/util.h:25,
                 from src/third-party/flatbuffers/flexbuffers.h:26,
                 from ./pch/main-pch.hpp:75,
                 from <command-line>:
src/third-party/flatbuffers/stl_emulation.h: In member function 'constexpr flatbuffers::span<T, Extent>& flatbuffers::span<T, Extent>::operator=(const flatbuffers::span<T, Extent>&)':
src/third-party/flatbuffers/stl_emulation.h:550:12: error: assignment of read-only member 'flatbuffers::span<T, Extent>::count_'
  550 |     count_ = other.count_;
      |     ~~~~~~~^~~~~~~~~~~~~~
```
