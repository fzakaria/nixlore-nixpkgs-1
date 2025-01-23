From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Thu, 23 Jan 2025 23:56:42 +0000
Message-ID: <373461.c2611253108@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2611253108
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you so much for making this work! I hadn't been able to figure out wasm things myself when I tried. I see Ofborg fails to build `python3Packages.rerun-sdk` failing at tests, but it's the same failure as https://hydra.nixos.org/build/286308631/nixlog/1. Regarding the diff, I wonder if `preBuild` would be a more appropriate place for `build-web-viewer`? Also we should maybe make `--features analytics,grpc,map_view` configurable? Not sure how intuitive it is that `buildFeatures` are ignored for part of the build
