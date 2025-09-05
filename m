From: "ReeSilva" <ReeSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: 1.50.0 fails its test-suite on macOS, breaking nix-darwin builds
Date: Fri, 05 Sep 2025 16:49:03 +0000
Message-ID: <403235.c3259068430@nixpkgs.nixlore.dev>
In-Reply-To: <403235@nixpkgs.nixlore.dev>
References: <403235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403235#issuecomment-3259068430
X-GitHub-Login: ReeSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on @n8henrie. I've been experiencing this for the last 15 hours (first build until it failed took almost 5h ⏲️)
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`
