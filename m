From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice with gcc.arch set
Date: Sat, 07 Jun 2025 22:42:08 +0000
Message-ID: <398633.c2953167009@nixpkgs.nixlore.dev>
In-Reply-To: <398633@nixpkgs.nixlore.dev>
References: <398633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398633#issuecomment-2953167009
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [comment about this in upstream source code](https://github.com/LibreOffice/core/blob/a383d7afa4e82bea728ecddf1bc44bbd9fd0eddb/sc/qa/unit/functions_array.cxx#L28-L31) makes this sound similar to https://github.com/NixOS/nixpkgs/issues/362759#issuecomment-2927647650.

Given that other distros are skipping this test, it would make sense to do the same here.
