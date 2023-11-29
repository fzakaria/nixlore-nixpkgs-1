From: "nepet" <nepet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 23.08.1 -> 23.11
Date: Wed, 29 Nov 2023 19:39:26 +0000
Message-ID: <270897.c1832587346@nixpkgs.nixlore.dev>
In-Reply-To: <270897@nixpkgs.nixlore.dev>
References: <270897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270897#issuecomment-1832587346
X-GitHub-Login: nepet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU it is a mix of both. `--developer` during runtime will enable dev features, basically all (or most ) of the options and commands that start with `dev-`. `--enable-debugbuild` will enable stuff that need to be set during compile time. So both combined replace the old `--enable-debug`.
