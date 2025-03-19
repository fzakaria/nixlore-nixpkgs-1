From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Wed, 19 Mar 2025 18:23:09 +0000
Message-ID: <379891.c2737629348@nixpkgs.nixlore.dev>
In-Reply-To: <379891@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#issuecomment-2737629348
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's going to be bit-for-bit equivalent, that'd make an excellent test for future updates.

Good idea. Unfortunately, it's not. If I had to guess it's due to the use of unsorted maps in IR generation. The Arch AUR packages use basic std tests transpiling for testing. This could be implemented here as well, although it doesn't really test much.

Also, `clang` is the preferred default backend compiler (see [here](https://manual.jule.dev/compiler/backend/)). Is there a way to make it the default here or something like that?
