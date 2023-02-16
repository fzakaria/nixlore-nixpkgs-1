From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugins don't work well for nixpkgs or NixOS
Date: Thu, 16 Feb 2023 07:53:37 +0000
Message-ID: <295035.c1988793583@nixpkgs.nixlore.dev>
In-Reply-To: <295035@nixpkgs.nixlore.dev>
References: <295035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295035#issuecomment-1988793583
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another example is `libvisual`
- `libvisual` loads plugins from a fixed location. Fixed path is set at build time.
- `libvisual-plugins` (a separate package) intends to place the plugins into that path, depends on `libvisual` at build time.

What should this fixed path be if we were to chose one? How to populate it with plugins?
