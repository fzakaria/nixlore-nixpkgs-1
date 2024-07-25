From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.12.7_=E2=86=92_2.13.2?=
Date: Thu, 25 Jul 2024 07:04:39 +0000
Message-ID: <326637.c2249606061@nixpkgs.nixlore.dev>
In-Reply-To: <326637@nixpkgs.nixlore.dev>
References: <326637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326637#issuecomment-2249606061
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] libspatialite: it's missing zlib right now but mainly it's missing the libxml2 http API.
  ```
  [...]/libspatialite.so: undefined reference to `xmlNanoHTTPCleanup'
  ```
  /cc maintainers (subset for now): @dotlambda, @imincik
  https://github.com/NixOS/nixpkgs/pull/330337
