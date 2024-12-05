From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: init at 2.11.3
Date: Thu, 05 Dec 2024 16:09:49 +0000
Message-ID: <301821.c2520791304@nixpkgs.nixlore.dev>
In-Reply-To: <301821@nixpkgs.nixlore.dev>
References: <301821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301821#issuecomment-2520791304
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on Darwin. Please fix or mark as broken.
```
[  7%] Building C object manymouse/CMakeFiles/manymouse.dir/linux_evdev.c.o
[  7%] Building C object manymouse/CMakeFiles/manymouse.dir/macosx_hidmanager.c.o
/tmp/nix-build-hypseus-singe-2.11.3.drv-0/source/src/manymouse/macosx_hidmanager.c:24:10: fatal error: 'IOKit/hid/IOHIDLib.h' file not found
#include <IOKit/hid/IOHIDLib.h>
         ^~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [manymouse/CMakeFiles/manymouse.dir/build.make:104: manymouse/CMakeFiles/manymouse.dir/macosx_hidmanager.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:519: manymouse/CMakeFiles/manymouse.dir/all] Error 2
make: *** [Makefile:111: all] Error 2
error: boost::bad_format_string: format-string is ill-formed
```
