From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-05-31
Date: Sun, 09 Jun 2024 05:15:21 +0000
Message-ID: <316075.c2156324180@nixpkgs.nixlore.dev>
In-Reply-To: <316075@nixpkgs.nixlore.dev>
References: <316075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316075#issuecomment-2156324180
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] electron on *-linux [fails](https://hydra.nixos.org/build/262441504) with
  ```
  ld.lld: error: Invalid record (Producer: 'LLVM18.1.7' Reader: 'LLVM 17.0.6')
  ```
  #318857
  
- [x] chromium on *-linux [fails](https://hydra.nixos.org/build/262492726) with
  ```
  FAILED: obj/chrome/browser/devtools/devtools/devtools_window.o
  In file included from ../../chrome/browser/devtools/devtools_window.cc:32:
  ../../chrome/browser/file_select_helper.h:16:10: fatal error: 'components/enterprise/buildflags/buildflags.h' file not found
   16 | #include "components/enterprise/buildflags/buildflags.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  ```
  Fixed in PR https://github.com/NixOS/nixpkgs/pull/319332
