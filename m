From: "olegrok" <olegrok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libbacktrace
Date: Thu, 09 Nov 2023 08:17:11 +0000
Message-ID: <266420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266420
X-GitHub-Login: olegrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's impossible to build libbacktrace with pkgsMusl and pkgsStatic.

In case of musl it segfaults (probably it could be fixed in case if zstd will be disabled (but currently it's impossible to pass such options)

In case of static build it fails with with ld error.

Both logs are below:
[static.log](https://github.com/NixOS/nixpkgs/files/13305569/static.log)
[musl.log](https://github.com/NixOS/nixpkgs/files/13305570/musl.log)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266420
