From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-connections: 47.2.1 -> 48.0
Date: Sun, 27 Apr 2025 06:24:29 +0000
Message-ID: <402132.c2833199959@nixpkgs.nixlore.dev>
In-Reply-To: <402132@nixpkgs.nixlore.dev>
References: <402132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402132#issuecomment-2833199959
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-update's [skiplist](https://github.com/nix-community/nixpkgs-update/blob/363f92cdbbf57bb13eec95c22c2b068d45fa2cea/src/Skiplist.hs#L168) no longer works for gnome packages with 05580f4b4433fda48fff30f60dfd303d6ee05d21.
