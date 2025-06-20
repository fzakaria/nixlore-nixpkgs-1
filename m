From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtensor: 0.25.0 -> 0.26.0
Date: Fri, 20 Jun 2025 21:02:45 +0000
Message-ID: <414307.c2992847935@nixpkgs.nixlore.dev>
In-Reply-To: <414307@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307#issuecomment-2992847935
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a question, is [xeus-zeromq](https://github.com/jupyter-xeus/xeus-zmq) pulling in LLVM 13 intended behavior with `clangStdenv`? The package builds fine with `stdenv` proper with gcc 14

xtl touches xeus-zeromq which is where my question comes from.
