From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Wed, 08 May 2024 04:19:57 +0000
Message-ID: <309788.c2099710298@nixpkgs.nixlore.dev>
In-Reply-To: <309788@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#issuecomment-2099710298
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a different crash with ld 951.9. See the gist for the full crash log from Console.app.

```
ld: warning: object file (/nix/store/krwh63risgpkdw9x3d6ih9jqadl6v3aa-Libsystem-1238.60.2/lib/dylib1.10.5.o) was built for newer macOS version (10.6) than being linked (10.5)
ld: warning: dylib (/nix/store/ali57avprggl9jwd2lsk2x263yjih857-gettext-0.21.1/lib/libintl.dylib) was built for newer macOS version (10.12) than being linked (10.5)
/nix/store/ym3pmv0v68h7qgn5466922djjxa4kisw-clang-wrapper-18.1.5/bin/ld: line 266: 66010 Segmentation fault: 11  /nix/store/5dqbjcafpjmpiwj9bxv89zqiln0fr7qs-cctools-binutils-darwin-1010.6/bin/ld ">
collect2: error: ld returned 139 exit status
```

https://gist.github.com/reckenrode/52a42d70480d5cef9cae8499d49019dd
