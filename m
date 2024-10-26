From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sat, 26 Oct 2024 08:57:44 +0000
Message-ID: <333837.c2439438415@nixpkgs.nixlore.dev>
In-Reply-To: <333837@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#issuecomment-2439438415
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I think refactoring the packages so that they rely on the same underlying, parameterized nix build is a great idea! Let me do that -- and thank you for chiming in. I kind of just didn't know what the conventions were around that, so kept things simple and "copy-paste" until someone suggested a better way.
> 
> However, I think we'll need two `Cargo.lock` files regardless. The plugins are defined at build-time and the selection of plugins are used in the upstream `make` build to dynamically generate the proper `Cargo.lock` file (hence why I opted to check it in at all originally). There's probably a better, clever way to work with dynamic `Cargo.lock` files with nixpkgs' rust tooling, but I haven't been able to figure it out.

Looks good ! Feel free to ping me whenever this will be ready.
