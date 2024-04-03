From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: docfd
Date: Wed, 03 Apr 2024 08:04:30 +0000
Message-ID: <300987.c2033837834@nixpkgs.nixlore.dev>
In-Reply-To: <300987@nixpkgs.nixlore.dev>
References: <300987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300987#issuecomment-2033837834
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi thanks for the report. I currently have a PR for version 4.0.0, but this same build error occurs there too, so it's unrelated to version. Strangely docfd builds fine on aarch64-darwin. The problem is with x86_64-darwin, and specifically with the ocaml dependency `eio_posix` which fails to build as your error message shows. I'm going to open an issue for that an ping the maintainer.
