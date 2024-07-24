From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 01:20:21 +0000
Message-ID: <318226.c2246675599@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2246675599
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> changed ... to use CMAKE_PREFIX_PATH in 2010 but perhaps things have changed enough since then to make it work.

This is mainly used for `find_package` (`*Config.cmake` files) and it was big surprise to us in https://github.com/NixOS/nixpkgs/pull/329452 that it also affects `find_program`
