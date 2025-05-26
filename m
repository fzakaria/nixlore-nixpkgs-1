From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Mon, 26 May 2025 07:17:59 +0000
Message-ID: <411030.c2908796252@nixpkgs.nixlore.dev>
In-Reply-To: <411030@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#issuecomment-2908796252
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [nixpkgs-reviewd](https://github.com/phanirithvij/nixpkgs-reviewd) workflow finished

**Status and logs**: https://github.com/phanirithvij/nixpkgs-reviewd/actions/runs/15248146406

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411030`
Commit: `b670ef635da88d9deb9d81b703b1e8643ac575b8`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- efibooteditor

---

Error logs: `aarch64-darwin`

efibooteditor
<pre>[ 52%] Building CXX object CMakeFiles/efibooteditor.dir/src/efikeysequence.cpp.o
[ 54%] Building CXX object CMakeFiles/efibooteditor.dir/src/efikeysequenceedit.cpp.o
[ 55%] Building CXX object CMakeFiles/efibooteditor.dir/src/filepathdelegate.cpp.o
[ 57%] Building CXX object CMakeFiles/efibooteditor.dir/src/filepathdialog.cpp.o
[ 58%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkey.cpp.o
[ 60%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeydelegate.cpp.o
[ 61%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeylistmodel.cpp.o
[ 63%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeysdialog.cpp.o
[ 64%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeysview.cpp.o
[ 66%] Building CXX object CMakeFiles/efibooteditor.dir/src/driveinfo.darwin.cpp.o
[ 67%] Building C object CMakeFiles/efibooteditor.dir/src/efivar-lite.c.o
[ 69%] Building C object CMakeFiles/efibooteditor.dir/src/efivar-lite.darwin.c.o
/tmp/nix-build-efibooteditor-1.5.3.drv-0/source/src/efivar-lite.darwin.c:34:20: error: identifier '_get_nvram_variable_name' is reserved because it starts with '_' at global scope [-Werror,-Wreserved-identifier]
   34 | static CFStringRef _get_nvram_variable_name(const efi_guid_t *guid, const char *name)
      |                    ^
1 error generated.
make[2]: *** [CMakeFiles/efibooteditor.dir/build.make:611: CMakeFiles/efibooteditor.dir/src/efivar-lite.darwin.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:97: CMakeFiles/efibooteditor.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411030`
Commit: `b670ef635da88d9deb9d81b703b1e8643ac575b8`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- efibooteditor

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411030`
Commit: `b670ef635da88d9deb9d81b703b1e8643ac575b8`

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- efibooteditor

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411030`
Commit: `b670ef635da88d9deb9d81b703b1e8643ac575b8`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- efibooteditor

---

Error logs: `x86_64-darwin`

efibooteditor
<pre>[ 52%] Building CXX object CMakeFiles/efibooteditor.dir/src/efikeysequence.cpp.o
[ 54%] Building CXX object CMakeFiles/efibooteditor.dir/src/efikeysequenceedit.cpp.o
[ 55%] Building CXX object CMakeFiles/efibooteditor.dir/src/filepathdelegate.cpp.o
[ 57%] Building CXX object CMakeFiles/efibooteditor.dir/src/filepathdialog.cpp.o
[ 58%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkey.cpp.o
[ 60%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeydelegate.cpp.o
[ 61%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeylistmodel.cpp.o
[ 63%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeysdialog.cpp.o
[ 64%] Building CXX object CMakeFiles/efibooteditor.dir/src/hotkeysview.cpp.o
[ 66%] Building CXX object CMakeFiles/efibooteditor.dir/src/driveinfo.darwin.cpp.o
[ 67%] Building C object CMakeFiles/efibooteditor.dir/src/efivar-lite.c.o
[ 69%] Building C object CMakeFiles/efibooteditor.dir/src/efivar-lite.darwin.c.o
/tmp/nix-build-efibooteditor-1.5.3.drv-0/source/src/efivar-lite.darwin.c:34:20: error: identifier '_get_nvram_variable_name' is reserved because it starts with '_' at global scope [-Werror,-Wreserved-identifier]
   34 | static CFStringRef _get_nvram_variable_name(const efi_guid_t *guid, const char *name)
      |                    ^
1 error generated.
make[2]: *** [CMakeFiles/efibooteditor.dir/build.make:611: CMakeFiles/efibooteditor.dir/src/efivar-lite.darwin.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:97: CMakeFiles/efibooteditor.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
