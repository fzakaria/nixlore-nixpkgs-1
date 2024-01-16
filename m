From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Tue, 16 Jan 2024 19:52:19 +0000
Message-ID: <281371.rc1453945358@nixpkgs.nixlore.dev>
In-Reply-To: <281371.rc1453914967@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.rc1453914967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1453945358
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix

What annoys me a bit is that the current form doesn't let one pass a cxxStdlib directly, in place of `modelStdenv`

`useLibsFrom = { stdenvForLibs ? null, cxxStdlib ? stdenvForLibs.cc.cc.lib }: targetStdenv: ...` would...
