From: "oworope" <oworope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odin lang raylib is broken
Date: Sat, 28 Dec 2024 04:59:12 +0000
Message-ID: <348498.c2564182836@nixpkgs.nixlore.dev>
In-Reply-To: <348498@nixpkgs.nixlore.dev>
References: <348498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348498#issuecomment-2564182836
X-GitHub-Login: oworope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that Odin uses built-in libraries for vendor libs, and they probably use glfw from `/usr/lib` or `/lib` or whatever, not `/nix/store`
