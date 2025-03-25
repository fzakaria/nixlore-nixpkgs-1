From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: do not use native cpu optimizations
Date: Tue, 25 Mar 2025 22:48:34 +0000
Message-ID: <393166.c2752713581@nixpkgs.nixlore.dev>
In-Reply-To: <393166@nixpkgs.nixlore.dev>
References: <393166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393166#issuecomment-2752713581
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Titaniumtown how come this `target-cpu=native` got through Nix's no-native sanitizer?
Perhaps we are lacking something here!
