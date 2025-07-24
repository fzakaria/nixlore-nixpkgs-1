From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin: use external Raylib instead of vendored
Date: Thu, 24 Jul 2025 19:17:14 +0000
Message-ID: <422677.c3114605587@nixpkgs.nixlore.dev>
In-Reply-To: <422677@nixpkgs.nixlore.dev>
References: <422677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422677#issuecomment-3114605587
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @diniamo! Does this still allow compiling binaries that statically link to raylib (i.e. the behaviour when `RAYLIB_SHARED=false`)?
