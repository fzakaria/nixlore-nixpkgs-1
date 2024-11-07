From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pyload-ng
Date: Thu, 07 Nov 2024 01:49:17 +0000
Message-ID: <354115.c2461150973@nixpkgs.nixlore.dev>
In-Reply-To: <354115@nixpkgs.nixlore.dev>
References: <354115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354115#issuecomment-2461150973
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

js2py had a critical security vulnerability and was therefore removed (#349550) which is why pyload no longer builds with python3.11 (the version used by nixos-23.11).
You can use the nixos-unstable version of pyload-ng (set `services.pyload.package` accordingly) until nixos-24.11 releases.

(Ideally the error would mention this but I don't think that's worth working on at this point)
