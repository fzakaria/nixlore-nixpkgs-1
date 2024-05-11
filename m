From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nut_2.8.0_=E2=86=92_2.8.2?=
Date: Sat, 11 May 2024 17:06:10 +0000
Message-ID: <310868.c2105956676@nixpkgs.nixlore.dev>
In-Reply-To: <310868@nixpkgs.nixlore.dev>
References: <310868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310868#issuecomment-2105956676
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this error, @nbp or anyone wanna take a look?

```log
        > Makefile.am: installing './INSTALL'
       > Makefile.am: error: required file './NEWS' not found
       > Makefile.am: error: required file './README' not found
       > clients/Makefile.am: installing './depcomp'
       > configure.ac:4981: error: required file 'scripts/augeas/nutupsconf.aug.in' not found
       > configure.ac:4981: error: required file 'scripts/devd/nut-usb.conf.in' not found
       > configure.ac:4873: error: required file 'scripts/systemd/nut-common-tmpfiles.conf.in' not found
       > configure.ac:4981: error: required file 'scripts/udev/nut-usbups.rules.in' not found
       > parallel-tests: installing './test-driver'
       > autoreconf: error: automake failed with exit status: 1
```
