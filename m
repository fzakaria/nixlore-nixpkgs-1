From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] qt6.qtwebengine: fix build
Date: Sun, 13 Jul 2025 06:26:29 +0000
Message-ID: <424554.c3066642196@nixpkgs.nixlore.dev>
In-Reply-To: <424554@nixpkgs.nixlore.dev>
References: <424554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424554#issuecomment-3066642196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, locally I (still) get
```
CMake Error at cmake/QtToolchainHelpers.cmake:21 (message):
  Can't determine darwin macosx SDK version.  Error:
Call Stack (most recent call first):
  cmake/QtToolchainHelpers.cmake:361 (get_darwin_sdk_version)
  src/core/CMakeLists.txt:316 (append_compiler_linker_sdk_setup)
```

No idea what's wrong here, and I don't have mental capacity for this, I'm afraid.
