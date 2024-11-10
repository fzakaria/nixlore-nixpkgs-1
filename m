From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: remove stdenv.cc.cc from runtimeDeps
Date: Sun, 10 Nov 2024 18:29:41 +0000
Message-ID: <354924.c2466837874@nixpkgs.nixlore.dev>
In-Reply-To: <354924@nixpkgs.nixlore.dev>
References: <354924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354924#issuecomment-2466837874
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably working as `lib.getLib stdenv.cc.cc`, which does contain libraries that many binary packages need at runtime? (Just a guess.)
