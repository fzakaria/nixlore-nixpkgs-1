From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Mon, 28 Oct 2024 15:23:02 +0000
Message-ID: <333837.c2441897673@nixpkgs.nixlore.dev>
In-Reply-To: <333837@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#issuecomment-2441897673
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please separate `dmenu-rs: move to pkgs/by-name`, or people will have problems trace original files. Others seems fine

Oh thanks for mentioning that! It hadn't occurred to me.

I've now split out the move of `dmenu-rs` to `pkgs/by-name` into its own commit.
