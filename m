From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtasn1: 4.19.0 -> 4.20.0
Date: Sat, 08 Feb 2025 10:39:55 +0000
Message-ID: <379969.c2644866374@nixpkgs.nixlore.dev>
In-Reply-To: <379969@nixpkgs.nixlore.dev>
References: <379969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379969#issuecomment-2644866374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test defined in `passthru.tests` did not pass.

I fail to reproduce that.  Picked this atop nixpkgs master and `libtasn1.tests` passed (x86_64 NixOS).
