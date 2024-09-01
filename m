From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: use nix*Log functions
Date: Sun, 01 Sep 2024 12:23:27 +0000
Message-ID: <338789.c2323317234@nixpkgs.nixlore.dev>
In-Reply-To: <338789@nixpkgs.nixlore.dev>
References: <338789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338789#issuecomment-2323317234
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think whatever meson does it should match stdenv, which is still using echoCmd for its equivalents of what we're doing here.
