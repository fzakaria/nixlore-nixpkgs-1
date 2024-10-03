From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays have incorrect `stdenv.hostPlatform` starting in NixOS 24.05
Date: Thu, 03 Oct 2024 07:51:45 +0000
Message-ID: <325318.c2390753157@nixpkgs.nixlore.dev>
In-Reply-To: <325318@nixpkgs.nixlore.dev>
References: <325318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325318#issuecomment-2390753157
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect leads me to believe that first "bad" commit that causes this issue is https://github.com/NixOS/nixpkgs/commit/0863f6d2da0be5e8d7e3fb316ef58cdfe145220b, although checking over it quickly, I don't see anything in there that would cause the issue, although I'm not an expert at Nix. I can reproduce the issue on https://github.com/NixOS/nixpkgs/commit/0863f6d2da0be5e8d7e3fb316ef58cdfe145220b, but on the previous commit, https://github.com/NixOS/nixpkgs/commit/bf6f0d3cf4e1ed8c146b4e028b80be26383f5036, there doesn't seem to be any problem.
