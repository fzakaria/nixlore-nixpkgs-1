From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: passthru clang when stdenv.cc.isClang
Date: Wed, 08 Jan 2025 20:59:26 +0000
Message-ID: <370969.c2578655048@nixpkgs.nixlore.dev>
In-Reply-To: <370969@nixpkgs.nixlore.dev>
References: <370969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370969#issuecomment-2578655048
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Purely for what it's worth: I'm surprised this needs such special handling, I would have thought there would be some kind of generic way to specify the compiler through an envvar. Naively I even hoped it would just pick it up from "whatever stdenv is".

Thanks for the patch, anyway 👍
