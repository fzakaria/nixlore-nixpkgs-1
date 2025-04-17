From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Thu, 17 Apr 2025 10:04:05 +0000
Message-ID: <350410.c2812392048@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-2812392048
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Hydra is green on `master`, and the build results have been cached (you can download them from hydra with `nix-store -r /nix/store/zbr4fi11j897pa9jikqpviz57kagvizv-nodejs-22.14.0-dev /nix/store/9rp5sb2nb5549qqax4v6ly4glixjm6d5-nodejs-22.14.0-libv8 /nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0`). Closing this.
