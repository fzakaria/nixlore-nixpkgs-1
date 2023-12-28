From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: 0.11 -> 0.12
Date: Thu, 28 Dec 2023 19:27:56 +0000
Message-ID: <276099.c1871436901@nixpkgs.nixlore.dev>
In-Reply-To: <276099@nixpkgs.nixlore.dev>
References: <276099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276099#issuecomment-1871436901
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An error compiling a dependency is currently blocking:
```_
error: couldn't read /build/iroh-0.12.0-vendor.tar.gz/watchable/src/.crate-docs.md: No such file or directory (os error 2)
 --> /build/iroh-0.12.0-vendor.tar.gz/watchable/src/lib.rs:1:10
  |
1 | #![doc = include_str!(".crate-docs.md")]
  |          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
