From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.kexec-tools
Date: Wed, 05 Jun 2024 19:32:22 +0000
Message-ID: <317526.c2150809991@nixpkgs.nixlore.dev>
In-Reply-To: <317526@nixpkgs.nixlore.dev>
References: <317526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317526#issuecomment-2150809991
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`config.log` has:
```
configure:2939: aarch64-unknown-linux-gnu-gcc -V >&5
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-V'
aarch64-unknown-linux-gnu-gcc: fatal error: no input files
compilation terminated.
configure:2950: $? = 1
configure:2939: aarch64-unknown-linux-gnu-gcc -qversion >&5
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-qversion'; did you mean '--version'?
aarch64-unknown-linux-gnu-gcc: fatal error: no input files
compilation terminated.
configure:2950: $? = 1
configure:2939: aarch64-unknown-linux-gnu-gcc -version >&5
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-version'
aarch64-unknown-linux-gnu-gcc: fatal error: no input files
compilation terminated.
configure:2950: $? = 1
configure:2970: checking whether the C compiler works
configure:2992: aarch64-unknown-linux-gnu-gcc    conftest.c  >&5
/nix/store/v71nlgkf8g6d36gac9r44pmlx54mdql3-binutils-2.41/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/v71nlgkf8g6d36gac9r44pmlx54mdql3-binutils-2.41/bin/ld: cannot find crti.o: No such file or directory
/nix/store/v71nlgkf8g6d36gac9r44pmlx54mdql3-binutils-2.41/bin/ld: cannot find -lgcc_s: No such file or directory
collect2: error: ld returned 1 exit status
configure:2996: $? = 1
configure:3036: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "kexec-tools"
| #define PACKAGE_TARNAME "kexec-tools"
| #define PACKAGE_VERSION "2.0.28"
| #define PACKAGE_STRING "kexec-tools 2.0.28"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| /* end confdefs.h.  */
|
| int
| main (void)
| {
|
|   ;
|   return 0;
| }
configure:3041: error: in `/build/kexec-tools-2.0.28':
configure:3043: error: C compiler cannot create executables
See `config.log' for more details
```
