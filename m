From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Fri, 01 Mar 2024 19:06:38 +0000
Message-ID: <290808.c1973764286@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1973764286
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny thing is that the docs [mention full XCode is NOT required](https://github.com/corretto/corretto-17/blob/develop/doc/building.md#apple-xcode) but there is a [direct dependency on the "metal" executable](https://github.com/corretto/corretto-17/blob/develop/make/autoconf/toolchain.m4#L737).
