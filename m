From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: update aarch64 gnu
Date: Wed, 26 Jun 2024 19:11:54 +0000
Message-ID: <321118.c2192452755@nixpkgs.nixlore.dev>
In-Reply-To: <321118@nixpkgs.nixlore.dev>
References: <321118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321118#issuecomment-2192452755
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused about the relationship between the musl and gnu toolchains here - you point at a build of the musl bootstrap tools on hydra.

It's also not totally clear where the hash `dk28gq49ckmgwpnx36709ff0hxnkmqpk-stdenv-bootstrap-tools` comes from.
