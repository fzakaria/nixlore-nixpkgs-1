From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Fri, 24 Jan 2025 09:32:22 +0000
Message-ID: <373461.c2612066262@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2612066262
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi:
- I pushed nasm feature
- updated the title to include that bit
- move the cargo build wasm thing to `preBuild`

If user wants to overwrite `--features analytics,grpc,map_view` isn't overriding `preBuild` good enough? The goal of this PR is to deliver a `rerun` cli that is closer to what is being officially shipped.

> I see Ofborg fails to build python3Packages.rerun-sdk

I'm not familiar with nixpkgs ci, how can I reproduce that locally? And observe in github?
